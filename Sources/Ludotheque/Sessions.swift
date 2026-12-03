// SPDX-License-Identifier: GPL-3.0-or-later — Copyright (C) 2026 jeremdevgit — voir LICENSE
import AppKit

/// Playtime counter: after a launch, the next app that starts (that isn't a
/// launcher or a browser) is assumed to be the game and timed until it quits.
/// Running sessions are saved to disk (and refreshed by a heartbeat), so a game that is still running
/// when Ludothèque restarts keeps being timed, and one that ended meanwhile is credited with what was seen.
/// The time the Mac spends asleep is not counted.
@MainActor
final class PlaySessions {
    private var pending: (key: String, at: Date)?
    private var active: [pid_t: ActiveSession] = [:]
    private let onSession: (_ key: String, _ minutes: Int, _ start: Date, _ partial: Bool) -> Void
    private static let stateFile = "active-sessions.json"
    private var sleepStart: Date?
    private var heartbeat: Timer?
    private var recovered = false
    private var previous = Store<[ActiveSession]>.load(PlaySessions.stateFile, [])   // kept on disk until recovered
    private static let ignored: Set<String> = Set(Launchers.bundleIds.values).union([
        Launchers.heroic, Launchers.geforceNow, "com.valvesoftware.steam.helper", "com.epicgames.UnrealEngine.CrashReportClient",
        "com.apple.Safari", "com.google.Chrome", "com.brave.Browser", "org.mozilla.firefox", "com.microsoft.edgemac",
        "company.thebrowser.Browser", "com.operasoftware.Opera", "com.hnc.Discord", "com.tinyspeck.slackmacgap",
        "ru.keepcoder.Telegram", "net.whatsapp.WhatsApp", "com.microsoft.teams2", "com.spotify.client",
    ])

    init(onSession: @escaping (_ key: String, _ minutes: Int, _ start: Date, _ partial: Bool) -> Void) {
        self.onSession = onSession
        let nc = NSWorkspace.shared.notificationCenter
        nc.addObserver(forName: NSWorkspace.didLaunchApplicationNotification, object: nil, queue: .main) { [weak self] n in
            let app = n.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication
            MainActor.assumeIsolated { self?.launched(app) }
        }
        nc.addObserver(forName: NSWorkspace.didTerminateApplicationNotification, object: nil, queue: .main) { [weak self] n in
            let app = n.userInfo?[NSWorkspace.applicationUserInfoKey] as? NSRunningApplication
            MainActor.assumeIsolated { self?.terminated(app) }
        }
        nc.addObserver(forName: NSWorkspace.willSleepNotification, object: nil, queue: .main) { [weak self] _ in
            MainActor.assumeIsolated { self?.willSleep() }
        }
        nc.addObserver(forName: NSWorkspace.didWakeNotification, object: nil, queue: .main) { [weak self] _ in
            MainActor.assumeIsolated { self?.didWake() }
        }
    }

    /// Call once the library is loaded (titles known): picks up the sessions left by the previous run.
    func recoverPrevious() {
        guard !recovered else { return }
        recovered = true
        let saved = previous
        previous = []
        for s in saved {
            let running = NSRunningApplication(processIdentifier: s.pid)
            let alive = running.map { !$0.isTerminated } ?? false
            switch PlaySessionMath.recover(s, stillRunning: alive, runningLaunch: running?.launchDate) {
            case .resume: active[s.pid] = s
            case .finished(let minutes): onSession(s.key, minutes, s.start, true)
            case .discard: break
            }
        }
        persist()
    }

    private func persist() {
        Store<[ActiveSession]>.save(Self.stateFile, (previous + active.values).sorted { $0.start < $1.start })
        if active.isEmpty { heartbeat?.invalidate(); heartbeat = nil }
        else if heartbeat == nil {
            heartbeat = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in
                MainActor.assumeIsolated { self?.beat() }
            }
        }
    }

    private func beat() {
        guard sleepStart == nil else { return }
        let now = Date()
        for pid in Array(active.keys) {
            // A missed termination notification must not keep a session open forever.
            if let app = NSRunningApplication(processIdentifier: pid), !app.isTerminated { active[pid]?.lastSeen = now }
            else { finish(pid) }
        }
        persist()
    }

    private func willSleep() {
        sleepStart = Date()
        for pid in active.keys { active[pid]?.lastSeen = Date() }
        persist()
    }

    private func didWake() {
        guard let at = sleepStart else { return }
        sleepStart = nil
        let nap = Date().timeIntervalSince(at)
        guard nap > 0 else { return }
        for pid in active.keys { active[pid]?.slept += nap; active[pid]?.lastSeen = Date() }
        persist()
    }

    /// The game's process is not known yet (launched through a URL scheme).
    func expect(_ key: String) { pending = (key, Date()) }

    /// The game's process is known (direct .app or emulator launch).
    func track(_ key: String, pid: pid_t) {
        pending = nil
        let now = Date()
        active[pid] = ActiveSession(key: key, pid: pid, processLaunch: NSRunningApplication(processIdentifier: pid)?.launchDate, start: now, lastSeen: now)
        persist()
    }

    private func launched(_ app: NSRunningApplication?) {
        guard let app, let p = pending, Date().timeIntervalSince(p.at) < 180 else { return }
        let bundle = app.bundleIdentifier ?? ""
        if Self.ignored.contains(bundle) || bundle.hasPrefix("com.apple.") || bundle == Bundle.main.bundleIdentifier { return }
        if app.activationPolicy != .regular { return }
        // Ignore apps that declare a non-game category (chat, browser, utilities…).
        if let url = app.bundleURL, let cat = (Bundle2.info(url)?["LSApplicationCategoryType"] as? String)?.lowercased(),
           !cat.isEmpty, !cat.contains("game") { return }
        track(p.key, pid: app.processIdentifier)
    }

    private func terminated(_ app: NSRunningApplication?) {
        guard let pid = app?.processIdentifier else { return }
        finish(pid)
        persist()
    }

    private func finish(_ pid: pid_t) {
        guard let s = active.removeValue(forKey: pid) else { return }
        let minutes = PlaySessionMath.minutes(start: s.start, end: Date(), slept: s.slept)
        if minutes >= PlaySessionMath.minimumMinutes { onSession(s.key, minutes, s.start, false) }
    }
}
