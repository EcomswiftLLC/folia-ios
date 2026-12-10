import XCTest

/// Settings, Report an ad: the row exists and always does something when tapped.
final class ReportAdUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    /// Settings has a Report an ad row (Guideline 2.5.18), and tapping it does something: Mail opens, or the app shows
    /// the support address with a Copy address button (a simulator has no Mail app).
    func testSettingsHasReportAnAdRow() {
        XCUIDevice.shared.orientation = .portrait
        let app = XCUIApplication()
        app.launchArguments = ["-foScreen", "settings"]
        app.launch()

        let row = app.buttons["settings.reportAd"]
        if !row.waitForExistence(timeout: 30) {
            for _ in 0..<4 where !row.exists { app.swipeUp() }
        }
        XCTAssertTrue(row.exists, "Settings has no Report an ad row")
        for _ in 0..<4 where !row.isHittable { app.swipeUp() }
        XCTAssertTrue(row.isHittable, "the Report an ad row cannot be tapped")
        XCTAssertTrue(row.label.contains("Report an ad"), "the row reads \(row.label)")

        row.tap()
        let copy = app.alerts.buttons["Copy address"]
        let springboard = XCUIApplication(bundleIdentifier: "com.apple.springboard")
        let deadline = Date().addingTimeInterval(10)
        var outcome = false
        while Date() < deadline, !outcome {
            outcome = copy.exists || app.state != .runningForeground || springboard.alerts.firstMatch.exists
            if !outcome { RunLoop.current.run(until: Date().addingTimeInterval(0.5)) }
        }
        XCTAssertTrue(outcome, "tapping Report an ad did nothing")
        if copy.exists {
            XCTAssertTrue(app.alerts.staticTexts.matching(NSPredicate(format: "label CONTAINS 'support@ecomswiftllc.com'")).firstMatch.exists,
                          "the alert does not give the support address")
            copy.tap()
        }
    }
}
