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
