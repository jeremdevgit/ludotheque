// SPDX-License-Identifier: GPL-3.0-or-later — Copyright (C) 2026 jeremdevgit — voir LICENSE
import Foundation

/// A game process being timed. Saved to disk so a session survives Ludothèque being closed.
struct ActiveSession: Codable, Equatable {
    var key: String
    var pid: Int32
    /// start time of the process (`kp_proc.p_starttime`): tells a reused pid from the real game.
    var processLaunch: Date?
    var start: Date
    /// Last time Ludothèque saw the game running (heartbeat).
    var lastSeen: Date
    /// Seconds the Mac slept during the session (not play time).
    var slept: TimeInterval = 0
    /// The end (or a stretch) was not observed: the time is a lower bound.
    var partial: Bool?
}

enum PlaySessionMath {
    /// Sessions shorter than this are not recorded (a game that crashes on start).
    static let minimumMinutes = 1
    /// A single session is capped: beyond it the end was certainly missed (clock change, forgotten process).
    static let maximumMinutes = 24 * 60

    /// Whole minutes played between `start` and `end`, minus the time the Mac slept. Never negative.
    static func minutes(start: Date, end: Date, slept: TimeInterval = 0) -> Int {
        let seconds = end.timeIntervalSince(start) - max(0, slept)
        guard seconds.isFinite, seconds > 0 else { return 0 }
        return min(Int(seconds / 60), maximumMinutes)
    }

    /// What to do with a session found on disk when Ludothèque starts again.
    enum Recovery: Equatable {
        case resume                      // the game is still running: keep timing it
        case finished(minutes: Int)      // the game ended while we were closed: credit what we saw (a lower bound)
        case discard                     // nothing reliable to credit
    }

    static let heartbeatSeconds: TimeInterval = 60
    /// A gap between two sightings longer than this (about two beats) was not play time we saw.
    static let maximumGap: TimeInterval = 2.5 * heartbeatSeconds

    /// Same pid and (when both are known) same process start time.
    static func sameProcess(_ a: Date?, _ b: Date?) -> Bool {
        guard let a, let b else { return true }
        return abs(a.timeIntervalSince(b)) <= 2
    }

    /// Updates `lastSeen`; a gap far above the heartbeat (missed sleep, app closed) goes to `slept` and flags the session partial.
    static func absorbGap(_ s: inout ActiveSession, now: Date) {
        let gap = now.timeIntervalSince(s.lastSeen)
        if gap.isFinite, gap > maximumGap {
            s.slept += gap - heartbeatSeconds
            s.partial = true
        }
        if now > s.lastSeen { s.lastSeen = now }
    }

    /// Heartbeat. `missedWake`: a beat arrived while the Mac was still marked asleep (wake notification lost):
    /// nothing is counted as sleep.
    static func beat(_ s: inout ActiveSession, now: Date, missedWake: Bool) {
        if missedWake { s.lastSeen = now } else { absorbGap(&s, now: now) }
    }

    static func didWake(_ s: inout ActiveSession, sleptSince: Date, now: Date) {
        let nap = now.timeIntervalSince(sleptSince)
        if nap.isFinite, nap > 0 { s.slept += nap }
        s.lastSeen = now
    }

    static func best(_ list: [Measurability]) -> Measurability {
        if list.contains(.exact) { return .exact }
        if list.contains(.estimated) { return .estimated }
        return .none
    }

    static func recover(_ s: ActiveSession, stillRunning: Bool, runningLaunch: Date?) -> Recovery {
        if stillRunning {
            // Same pid but another process start time: the pid was reused, the game is gone.
            if !sameProcess(s.processLaunch, runningLaunch) {
                return finishedOrDiscard(s)
            }
            return .resume
        }
        return finishedOrDiscard(s)
    }

    private static func finishedOrDiscard(_ s: ActiveSession) -> Recovery {
        let m = minutes(start: s.start, end: s.lastSeen, slept: s.slept)
        return m >= minimumMinutes ? .finished(minutes: m) : .discard
    }

    /// Can Ludothèque measure play time for a game launched this way?
    enum Measurability: Equatable {
        case exact        // we start the process ourselves (app bundle, emulator)
        case estimated    // started through a store launcher: the game process is guessed
        case none         // cloud, not installed, library only
    }

    static func measurability(launchTarget: String?, installed: Bool) -> Measurability {
        guard installed, let t = launchTarget, !t.isEmpty else { return .none }
        if t.hasPrefix("emu:") || t.hasPrefix("/") { return .exact }
        if let scheme = URL(string: t)?.scheme?.lowercased(), scheme != "http", scheme != "https" { return .estimated }
        return .none
    }
}
