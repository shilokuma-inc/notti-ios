//
//  AppCopyrightTests.swift
//  nottiTests
//

import Foundation
@testable import notti
import Testing

/// アプリ内の著作権表示の値を確かめる
struct AppCopyrightTests {
    @Test
    func noticeHasYearAndName() {
        #expect(AppCopyright.notice == "© 2026 Takumi Muraishi")
    }

    @Test
    func descriptionStatesRights() {
        #expect(AppCopyright.description.contains("著作権"))
        #expect(AppCopyright.description.contains("許可なく複製・改変・再配布することはできません"))
    }

    @Test
    func accessibilityIdentifiers() {
        #expect(AppCopyright.AccessibilityID.notice == "copyrightNotice")
        #expect(AppCopyright.AccessibilityID.description == "copyrightDescription")
    }

    /// App Store の著作権表示（`AppStore/metadata/shared.json` の `copyright`）を書いたら、アプリ内の表示と同じであること。
    /// いまの shared.json には copyright が無い（Tools/upload_metadata.py が扱わない）ので、書かれるまでは比べない
    @Test
    func noticeMatchesAppStoreMetadataIfPresent() throws {
        // このファイルの場所からリポジトリの直下をたどる。ソースの無い環境（ビルド済みのテストだけを流すとき）では比べない
        let metadataURL = URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()
            .deletingLastPathComponent()
            .appendingPathComponent("AppStore/metadata/shared.json")
        guard FileManager.default.fileExists(atPath: metadataURL.path) else {
            return
        }
        let object = try JSONSerialization.jsonObject(with: Data(contentsOf: metadataURL))
        let metadata = try #require(object as? [String: Any])
        guard let copyright = metadata["copyright"] as? String else {
            return
        }
        #expect(copyright == AppCopyright.notice)
    }
}
