//
//  NottiUITests.swift
//  nottiUITests
//
//  Created by 村石 拓海 on 2024/05/12.
//

import XCTest

final class NottiUITests: XCTestCase {
    override func setUpWithError() throws {
        // UI テストでは失敗した時点で即座に止める
        continueAfterFailure = false
    }

    @MainActor
    func testLaunchShowsNotificationList() throws {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.navigationBars["通知"].waitForExistence(timeout: 5))
    }

    /// おやすみ時間の画面のいちばん下に、アプリの著作権表示が出ること
    @MainActor
    func testQuietHoursShowsCopyright() throws {
        let app = XCUIApplication()
        app.launchArguments.append("-inMemoryStore")
        app.launch()

        let quietHoursButton = app.navigationBars["通知"].buttons["おやすみ時間"]
        XCTAssertTrue(quietHoursButton.waitForExistence(timeout: 5))
        quietHoursButton.tap()

        let notice = app.staticTexts["copyrightNotice"]
        XCTAssertTrue(notice.waitForExistence(timeout: 5))
        XCTAssertEqual(notice.label, "© 2026 Takumi Muraishi")
        XCTAssertTrue(app.staticTexts["copyrightDescription"].exists)
    }
}
