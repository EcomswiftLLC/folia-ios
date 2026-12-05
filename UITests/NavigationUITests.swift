import XCTest

/// Walks a real path through the library stack: document, then a tool opened from its menu, then back.
final class NavigationUITests: XCTestCase {
    override func setUp() {
        continueAfterFailure = false
    }

    func testToolOpensFromADocumentInTheLibrary() {
        let app = XCUIApplication()
        app.launchArguments = ["-foScreen", "library"]
        XCUIDevice.shared.orientation = .portrait
        app.launch()

        let card = app.buttons.matching(identifier: "docCard").firstMatch
        XCTAssertTrue(card.waitForExistence(timeout: 90), "the seeded library")
        card.tap()
        let more = app.buttons["More actions"]
        XCTAssertTrue(more.waitForExistence(timeout: 20), "the document screen")
        more.tap()
        let numbers = app.buttons["Add page numbers"]
        XCTAssertTrue(numbers.waitForExistence(timeout: 10), "the document menu")
        numbers.tap()
        XCTAssertTrue(app.buttons["Add numbers"].waitForExistence(timeout: 30), "the page numbers tool")

        let shot = XCTAttachment(screenshot: app.screenshot())
        shot.name = "tool-from-library"
        shot.lifetime = .keepAlways
        add(shot)

        app.navigationBars.buttons.element(boundBy: 0).tap()
        XCTAssertTrue(more.waitForExistence(timeout: 20), "back on the document")
    }
}
