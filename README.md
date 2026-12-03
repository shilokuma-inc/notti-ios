# Notti（のっち）

Notti（のっち）の iOS アプリ（SwiftUI）。

アプリのコンセプトを見直し中のため、[shilokuma-inc/template-app-ios](https://github.com/shilokuma-inc/template-app-ios) の初期状態（Hello World）にリセットしています。
以前の「おせっかいアプリ」（タスクを完了するまで催促し続けるリマインダー）は別リポジトリで作り直します。

## Environment

- Xcode 26.6
- iOS 17.0 以上
- Swift 6（Swift 6 言語モード / Strict Concurrency）
- SwiftUI / Swift Testing / XCTest（UI テスト）
- SwiftLint 0.65.1（Build Tool Plugin）

## アプリ名

日本語では「のっち」、英字では「Notti」と書きます。ホーム画面・設定アプリ・通知に出る表示名は、アプリの言語が日本語なら「のっち」、それ以外なら「Notti」です。
小文字の `notti` はリポジトリ名・Bundle ID・モジュール名・スキーム名などの識別子にだけ使い、これらは変えません。

| 設定場所 | 内容 |
|---|---|
| [notti/Info.plist](notti/Info.plist) | 既定（日本語以外の言語）の表示名 `CFBundleDisplayName` = `Notti` |
| [notti/InfoPlist.xcstrings](notti/InfoPlist.xcstrings) | 言語ごとの表示名（en: `Notti` / ja: `のっち`） |
| [notti/AppDisplayName.swift](notti/AppDisplayName.swift) | アプリ内の文言に出すアプリ名（表示名をそのまま使う） |
| [AppStore/metadata/](AppStore/metadata) | App Store の説明文・キーワードでのアプリ名の表記 |

App Store 上のアプリ名（日本語「のっち」・英語「Notti」）は App Store Connect で付けます。

## Status

| branch \ workflow | Build | Archive | Upload |
|---|---|---|---|
| main | [![Build](https://github.com/shilokuma-inc/notti-ios/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/shilokuma-inc/notti-ios/actions/workflows/build.yml?query=branch%3Amain) | — | — |
| develop | [![Build](https://github.com/shilokuma-inc/notti-ios/actions/workflows/build.yml/badge.svg?branch=develop)](https://github.com/shilokuma-inc/notti-ios/actions/workflows/build.yml?query=branch%3Adevelop) | — | [![Upload](https://github.com/shilokuma-inc/notti-ios/actions/workflows/upload.yml/badge.svg?branch=develop)](https://github.com/shilokuma-inc/notti-ios/actions/workflows/upload.yml?query=branch%3Adevelop) |

## セットアップ

```bash
open notti.xcodeproj
```

署名情報やバージョンは pbxproj ではなく [Configs/Project.xcconfig](Configs/Project.xcconfig) に集約しています。

| 設定 | 値 |
|---|---|
| `DEVELOPMENT_TEAM` | `XU74X3434S` |
| `APP_BUNDLE_IDENTIFIER` | `jp.shilokuma.notti`（テストターゲットは `.Tests` / `.UITests` を付けて派生） |
| `MARKETING_VERSION` / `CURRENT_PROJECT_VERSION` | アプリのバージョン / ビルド番号（App Store Connect へのアップロード時は Xcode が自動で採番する。下記「ビルド番号」） |
| `IPHONEOS_DEPLOYMENT_TARGET` | 最低サポート OS |

## CI

| ブランチ・イベント | Build（ビルド + テスト + SwiftLint） | Archive（IPA Export） | Upload（App Store Connect） |
|---|:-:|:-:|:-:|
| `main` | ✅ | | |
| `develop` | ✅ | | ✅ |
| `release/**` | ✅ | | ✅ |
| その他の作業ブランチ（AskHub の作業ブランチ `askhub/**` を含む） | ✅（Unit テストのみ） | | |
| Pull Request の作成時（opened / reopened / ready_for_review） | ✅ | | |
| Fork からの Pull Request | ✅ | | |
| 手動実行（workflow_dispatch） | | ✅ | ✅ |

- Upload は Archive → IPA Export を含むため、`develop` / `release/**` では Archive を別途実行しません
- `main` への push で実行するのは Build だけです。Archive は手動実行（workflow_dispatch）のみです
- ドキュメントだけの変更（`**/*.md`、`docs/**`）では Build を実行しません。Upload（`develop` / `release/**` への push）は、ドキュメントだけの変更でも実行します
- 作業ブランチへの push では、時間のかかる UI テスト（`nottiUITests`）を省いて Unit テストだけ実行します。UI テストは Pull Request の作成時と `main` / `develop` / `release/**` への push で実行します。Fork からの Pull Request は push で実行されないため、更新（synchronize）を含むすべてのイベントで UI テストまで実行します
- AskHub の子 PR（作業ブランチ `askhub/**` 宛て）では、Pull Request のイベントで Build を実行しません（ブランチへの push の Unit テストで確かめます）。最終 PR（`askhub/**` → `develop`）は、更新のたびに UI テストまで実行します
- Xcode のバージョンは [.github/workflows/_build.yml](.github/workflows/_build.yml) と [.github/workflows/_archive.yml](.github/workflows/_archive.yml)、[.github/workflows/app-store-screenshots.yml](.github/workflows/app-store-screenshots.yml) の `xcode-version` で固定しています

そのほかのワークフロー:

| ワークフロー | トリガー | 内容 |
|---|---|---|
| Close goal Discussion | `epic-final` ラベルの PR が `develop` にマージされたとき | PR 本文の目印で指定されたゴール元の Discussion を解決済みで閉じる |
| Verify/App Store metadata | `AppStore/**` / `Tools/**` などを変更した Pull Request | App Store のメタデータの欠損・文字数超過と、スクリーンショットの撮影設定を検査する（ビルドなし） |
| Metadata/App Store | 手動実行のみ | `AppStore/metadata/*.json` を App Store Connect に反映する。mode は `dry-run`（既定・差分だけ）/ `upload` / `export`（現在値を JSON に書き出す） |
| Screenshots/App Store | 手動実行のみ | 撮影モードでスクリーンショットを表示サイズ × 言語ぶん撮り、App Store Connect に反映する（`upload` を外すと撮るだけ。結果は artifact） |

### Secrets

Archive / Upload / Metadata / Screenshots は App Store Connect API Key で認証します。Secrets は shilokuma-inc の **org Secrets** を `secrets: inherit` で使うため、リポジトリに Secrets を登録する必要はありません。

| Secret | 内容 |
|---|---|
| `EXPORT_OPTIONS` | `ExportOptions.plist` の内容（[docs/ExportOptions.sample.plist](docs/ExportOptions.sample.plist) が雛形。`destination` と、アップロード時の `manageAppVersionAndBuildNumber` はワークフロー側で上書きする） |
| `APPLE_API_KEY_BASE64` | App Store Connect の API Key（`.p8`）を base64 エンコードした文字列 |
| `APPLE_API_KEY_ID` | API Key の Key ID |
| `APPLE_API_ISSUER_ID` | API Key の Issuer ID |

### App Store Connect のアプリ

Bundle ID・証明書・プロビジョニングプロファイルは、Export のときに API Key で自動的に作成されます（`-allowProvisioningUpdates`）。
App Store Connect でのアプリ作成だけは API で行えないため、チーム `XU74X3434S` で Web 画面から作成します。

Upload ワークフローはアップロードの前にアプリの有無を確認し（[.github/scripts/check-app-store-app.rb](.github/scripts/check-app-store-app.rb)）、`jp.shilokuma.notti` のアプリが無ければ「新規アプリ」画面に入力する値（名前・バンドル ID・SKU など）を Job Summary に表示して止まります。表示された値でアプリを作成してから、ワークフローを再実行してください。
プライマリ言語は英語（米国）で名前は「Notti」、作成後に日本語のローカライズを足して名前を「のっち」にします（ローカライズの無い言語の App Store にはプライマリ言語の名前が出るため）。案内に出す名前は Archive したアプリの表示名（`notti/InfoPlist.xcstrings`）から読みます。

アプリを作成するまでは、Upload（`develop` / `release/**` への push を含む）と Metadata/App Store・Screenshots/App Store（の反映）は失敗します。

### ビルド番号

App Store Connect へのアップロード時だけ、ワークフローが ExportOptions の `manageAppVersionAndBuildNumber` を `true` にします（org 共有の `EXPORT_OPTIONS` Secret は変更せず、ランナー上のコピーだけを書き換える）。
Xcode が App Store Connect 上の最新ビルド番号を見て自動で増やすので、`CURRENT_PROJECT_VERSION` を手で上げる必要はありません。GitHub の artifact に残す IPA（Export）は `CURRENT_PROJECT_VERSION` のままです。

## App Store のメタデータとスクリーンショット

説明文・キーワード・URL とスクリーンショットの撮影設定はリポジトリで管理し、手動実行のワークフローで App Store Connect に反映します。

| ファイル | 内容 |
|---|---|
| [AppStore/languages.json](AppStore/languages.json) | App Store に載せる言語（いまは `ja`・`en`） |
| [AppStore/metadata/ja.json](AppStore/metadata/ja.json) / [en.json](AppStore/metadata/en.json) | 説明文・キーワード・プロモーションテキスト（言語ごと） |
| [AppStore/metadata/shared.json](AppStore/metadata/shared.json) | サポート URL・マーケティング URL（言語によらない） |
| [AppStore/screenshots.json](AppStore/screenshots.json) | 撮る画面と並び順、表示サイズ（iPhone 6.9 inch / iPad 13 inch）ごとの機種と寸法 |
| [notti/Screenshot/ScreenshotDemo.swift](notti/Screenshot/ScreenshotDemo.swift) | 撮影モード。起動引数 `-screenshot-demo` が無い通常の起動では何も変えない |
| [Tools/](Tools) | 検査・撮影・反映のスクリプト |

> [!WARNING]
> アプリのコンセプトが見直し中のため、`ja.json` / `en.json` / `shared.json` の値は検査を通すための**仮の値**です（`en.json` は訳文も確かめていません）。App Store Connect に反映する前に書き換えてください。

```bash
python3 Tools/upload_metadata.py --check                          # メタデータを手元で検査する
Tools/capture_screenshots.sh APP_IPHONE_67 ja                     # スクリーンショットを撮る（build/screenshots に出力）
```

反映するときは、Metadata/App Store を `dry-run` で実行して差分を確かめてから `upload` で実行します。スクリーンショットは Screenshots/App Store を `upload` を外して実行し、artifact で確かめてから反映します。

アプリ内の文言は日本語だけなので、英語のスクリーンショットにも日本語の画面が写ります。アプリを英語にするまでは、撮影も Screenshots/App Store も言語に `ja` を指定してください。
App Store Connect のバージョンに英語（米国）のローカライズが無いあいだは、Metadata / Screenshots を既定の `missing_locales`（`fail`）で実行すると書き込む前に止まり、日本語も反映されません。英語（米国）を追加してから実行するか、言語に `ja` を指定するか、`missing_locales` を `create` / `skip` にします。

## 構成

```
.
├── Configs/            # xcconfig（署名情報・バージョン・Deployment Target）
├── AppStore/           # App Store のメタデータ・スクリーンショットの撮影設定
├── notti/              # アプリ本体（SwiftUI）。Screenshot/ は撮影モード
├── nottiTests/         # Unit テスト（Swift Testing）
├── nottiUITests/       # UI テスト（XCTest）
├── notti.xcodeproj     # 共有スキーム notti を含む
├── docs/               # ExportOptions.plist のサンプル
├── Tools/              # App Store のメタデータ・スクリーンショットの検査・撮影・反映スクリプト
├── .swiftlint.yml      # SwiftLint 設定
└── .github/
    ├── ISSUE_TEMPLATE/
    ├── pull_request_template.md
    ├── scripts/        # check-app-store-app.rb（App Store Connect のアプリの有無を確認）
    └── workflows/
```

- プロジェクトはフォルダ同期グループ（Xcode 16 以降の形式）で管理しているため、ファイルの追加・削除で pbxproj は変わりません
- SwiftLint は Build Tool Plugin として全ターゲットに適用され、CI では `swiftlint lint --strict` としても実行されます

## License

© 2026 Takumi Muraishi. All rights reserved. 詳しくは [LICENSE](LICENSE) を見てください。

- リポジトリは CI のために public にしていますが、オープンソースではありません。ソースコード・絵・App Store の掲載情報の複製、改変、再配布、ストアへの提出は、書面での許可がない限りできません（GitHub の利用規約が認める閲覧と fork は除きます）
- このアプリの名前、アイコン、キャラクターを、ほかのアプリに使うこともできません
- フォントや音、Swift package など第三者の素材は、それぞれのライセンスのままです
- 2026 年 12 月 3 日にこの表示を入れる前の版は MIT License でした。その許諾は当時の版には引き続き及びますが、この表示を入れた後に加えた内容・変えた内容には及びません
