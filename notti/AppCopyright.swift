//
//  AppCopyright.swift
//  notti
//

import Foundation

/// このアプリの著作権表示。「おやすみ時間」の画面のいちばん下に出す
enum AppCopyright {
    /// 著作権表示（年と名義）。年は LICENSE の 1 行目の年。どの言語でも訳さない
    static let notice = "© 2026 Takumi Muraishi"
    /// 著作権表示の下に出す説明。アプリ内の文言は日本語だけなので日本語で持つ
    static let description = "このアプリのプログラム・デザイン・文章は、著作権で保護されています。許可なく複製・改変・再配布することはできません。"

    /// UI テストなどで表示を探すためのアクセシビリティの識別子
    enum AccessibilityID {
        static let notice = "copyrightNotice"
        static let description = "copyrightDescription"
    }
}
