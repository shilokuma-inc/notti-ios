//
//  AppCopyrightFooter.swift
//  notti
//

import SwiftUI

/// 設定の画面のいちばん下に出す、このアプリの著作権表示
struct AppCopyrightFooter: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(verbatim: AppCopyright.notice)
                .accessibilityIdentifier(AppCopyright.AccessibilityID.notice)
            Text(AppCopyright.description)
                .accessibilityIdentifier(AppCopyright.AccessibilityID.description)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    Form {
        Section {
        } footer: {
            AppCopyrightFooter()
        }
    }
}
