// SPDX-License-Identifier: GPL-3.0-or-later — Copyright (C) 2026 jeremdevgit — voir LICENSE
import Foundation

/// A game process being timed. Saved to disk so a session survives Ludothèque being closed.
struct ActiveSession: Codable, Equatable {
    var key: String
    var pid: Int32
    /// `NSRunningApplication.launchDate` of the process: tells a reused pid from the real game.
    var processLaunch: Date?
    var start: Date
    /// Last time Ludothèque saw the game running (heartbeat).
    var lastSeen: Date
    /// Seconds the Mac slept during the session (not play time).
    var slept: TimeInterval = 0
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

    static func recover(_ s: ActiveSession, stillRunning: Bool, runningLaunch: Date?) -> Recovery {
        if stillRunning {
            // Same pid but another process start time: the pid was reused, the game is gone.
            if let a = s.processLaunch, let b = runningLaunch, abs(a.timeIntervalSince(b)) > 2 {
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
