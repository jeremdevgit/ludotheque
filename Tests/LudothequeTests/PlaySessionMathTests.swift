import Foundation

@main
struct PlaySessionMathTests {
    static func main() {
        let t0 = Date(timeIntervalSince1970: 1_800_000_000)
        func at(_ s: Double) -> Date { t0.addingTimeInterval(s) }
        // minutes
        precondition(PlaySessionMath.minutes(start: t0, end: at(59)) == 0)
        precondition(PlaySessionMath.minutes(start: t0, end: at(3600)) == 60)
        precondition(PlaySessionMath.minutes(start: t0, end: at(3600), slept: 1800) == 30)       // sleep removed
        precondition(PlaySessionMath.minutes(start: t0, end: at(600), slept: 5000) == 0)          // never negative
        precondition(PlaySessionMath.minutes(start: at(100), end: t0) == 0)                       // clock went back
        precondition(PlaySessionMath.minutes(start: t0, end: at(90 * 86400)) == 24 * 60)          // capped
        precondition(PlaySessionMath.minutes(start: t0, end: Date(timeIntervalSince1970: .infinity)) == 0)
        // recovery
        var s = ActiveSession(key: "k", pid: 42, processLaunch: at(1), start: at(0), lastSeen: at(1800))
        precondition(PlaySessionMath.recover(s, stillRunning: true, runningLaunch: at(1.5)) == .resume)
        precondition(PlaySessionMath.recover(s, stillRunning: true, runningLaunch: at(9999)) == .finished(minutes: 30))   // pid reused
        precondition(PlaySessionMath.recover(s, stillRunning: false, runningLaunch: nil) == .finished(minutes: 30))
        s.slept = 600
        precondition(PlaySessionMath.recover(s, stillRunning: false, runningLaunch: nil) == .finished(minutes: 20))
        s.lastSeen = at(30)
        precondition(PlaySessionMath.recover(s, stillRunning: false, runningLaunch: nil) == .discard)
        s.processLaunch = nil
        s.lastSeen = at(7200)
        precondition(PlaySessionMath.recover(s, stillRunning: true, runningLaunch: at(5)) == .resume)   // identity unknown: trust the pid
        // gaps: resume after a missed sleep / quit Mac, heartbeat
        var g = ActiveSession(key: "k", pid: 1, processLaunch: nil, start: at(0), lastSeen: at(600))
        PlaySessionMath.absorbGap(&g, now: at(660))                         // normal: one beat late
        precondition(g.slept == 0 && g.partial != true && g.lastSeen == at(660))
        PlaySessionMath.absorbGap(&g, now: at(660 + 3600))                  // Mac asleep with the app closed
        precondition(g.slept == 3600 - PlaySessionMath.heartbeatSeconds && g.partial == true && g.lastSeen == at(4260))
        precondition(PlaySessionMath.minutes(start: g.start, end: g.lastSeen, slept: g.slept) == 12)
        var h = ActiveSession(key: "k", pid: 1, processLaunch: nil, start: at(0), lastSeen: at(100))
        PlaySessionMath.absorbGap(&h, now: at(50))                          // clock went back: nothing added
        precondition(h.slept == 0 && h.partial != true)
        // sleep notifications
        var w = ActiveSession(key: "k", pid: 1, processLaunch: nil, start: at(0), lastSeen: at(0))
        PlaySessionMath.didWake(&w, sleptSince: at(100), now: at(1000))
        precondition(w.slept == 900 && w.lastSeen == at(1000))
        PlaySessionMath.didWake(&w, sleptSince: at(2000), now: at(1000))    // negative nap ignored
        precondition(w.slept == 900)
        // beat with a missed didWake: no sleep added, no partial
        var b = ActiveSession(key: "k", pid: 1, processLaunch: nil, start: at(0), lastSeen: at(100))
        PlaySessionMath.beat(&b, now: at(5000), missedWake: true)
        precondition(b.slept == 0 && b.partial != true && b.lastSeen == at(5000))
        PlaySessionMath.beat(&b, now: at(5060), missedWake: false)
        precondition(b.slept == 0 && b.lastSeen == at(5060))
        PlaySessionMath.beat(&b, now: at(9000), missedWake: false)
        precondition(b.partial == true && b.slept > 0)
        // same process identity
        precondition(PlaySessionMath.sameProcess(at(1), at(2)))
        precondition(!PlaySessionMath.sameProcess(at(1), at(9)))
        precondition(PlaySessionMath.sameProcess(nil, at(9)))
        // best measurability of a group
        precondition(PlaySessionMath.best([.none, .estimated, .exact]) == .exact)
        precondition(PlaySessionMath.best([.none, .estimated]) == .estimated)
        precondition(PlaySessionMath.best([]) == .none)
        // codable round trip (state file)
        let data = try! JSONEncoder().encode([s])
        precondition(try! JSONDecoder().decode([ActiveSession].self, from: data) == [s])
        // measurability
        typealias M = PlaySessionMath
        precondition(M.measurability(launchTarget: "/Applications/Hades.app", installed: true) == .exact)
        precondition(M.measurability(launchTarget: "emu:dolphin|/roms/Zelda é 日本.iso", installed: true) == .exact)
        precondition(M.measurability(launchTarget: "steam://rungameid/440", installed: true) == .estimated)
        precondition(M.measurability(launchTarget: "steam://rungameid/440", installed: false) == .none)
        precondition(M.measurability(launchTarget: "https://store.example/game", installed: true) == .none)
        precondition(M.measurability(launchTarget: nil, installed: true) == .none)
        precondition(M.measurability(launchTarget: "", installed: true) == .none)
        print("play session math checks passed")
    }
}
