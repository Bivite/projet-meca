import XCTest

// Tourne l'iPhone simulé devant Safari (site du jeu) puis devant l'appli SQUAD LOCK.
// Les captures vont dans le dossier SHOTS (variable TEST_RUNNER_SHOTS de xcodebuild) et dans le rapport du test.
final class Rotation: XCTestCase {
    let dir = ProcessInfo.processInfo.environment["SHOTS"] ?? NSTemporaryDirectory()
    var journal: [String] = []

    func shot(_ name: String, _ app: XCUIApplication? = nil) {
        let s = XCUIScreen.main.screenshot()
        try? s.pngRepresentation.write(to: URL(fileURLWithPath: dir).appendingPathComponent(name + ".png"))
        let a = XCTAttachment(screenshot: s); a.name = name; a.lifetime = .keepAlways; add(a)
        var l = name + " : orientation " + String(XCUIDevice.shared.orientation.rawValue) + ", image " + String(Int(s.image.size.width)) + "x" + String(Int(s.image.size.height))
        if let app = app { let f = app.windows.firstMatch.frame; l += ", fenêtre de l'appli " + String(Int(f.width)) + "x" + String(Int(f.height)) }
        journal.append(l)
        try? journal.joined(separator: "\n").write(to: URL(fileURLWithPath: dir).appendingPathComponent("journal.txt"), atomically: true, encoding: .utf8)
    }

    func testSafariPuisAppli() throws {
        continueAfterFailure = true
        let dev = XCUIDevice.shared
        dev.orientation = .portrait

        // 1) Safari, ouvert sur le site du jeu juste avant le test (simctl openurl)
        let safari = XCUIApplication(bundleIdentifier: "com.apple.mobilesafari")
        safari.activate()
        sleep(30)
        shot("1_safari_vertical")
        dev.orientation = .landscapeLeft
        sleep(5)
        shot("2_safari_telephone_tourne")
        dev.orientation = .portrait
        sleep(4)

        // 2) L'appli SQUAD LOCK (verticale seulement)
        let app = XCUIApplication(bundleIdentifier: "com.bivite.squadlock")
        app.launch()
        sleep(35)
        shot("3_appli_vertical", app)
        dev.orientation = .landscapeLeft
        sleep(5)
        shot("4_appli_telephone_tourne_gauche", app)
        dev.orientation = .landscapeRight
        sleep(5)
        shot("5_appli_telephone_tourne_droite", app)
        dev.orientation = .portrait
        sleep(3)
        shot("6_appli_retour_vertical", app)

        let f = app.windows.firstMatch.frame
        XCTAssertGreaterThan(f.height, f.width, "la fenêtre de l'appli doit rester en hauteur")
    }
}
