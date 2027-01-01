# nyushi/homebrew-tap

macOS 向けの小さなツール「modoki（もどき）シリーズ」を Homebrew からインストールできる Tap です。普段使う道具を、自分に必要な機能に絞って作っています。

## modoki シリーズ

すべて Apple Silicon 搭載の Mac 向けです。

| ツール | 概要 | 対応 macOS |
| --- | --- | --- |
| [i3modoki](https://github.com/nyushi/i3modoki) | タイル型ウィンドウマネージャー。10 個のワークスペースをキーボードとマウスで操作 | 13 Ventura 以降 |
| [Imemodoki](https://github.com/nyushi/imemodoki) | ライブ変換・個人辞書を備えた日本語 IME。音声入力（macOS 26 以降）やオプションの MCP 連携にも対応 | 15 Sequoia 以降 |
| [LauncherModoki](https://github.com/nyushi/launchermodoki) | ⌘ Space でアプリを検索・起動するランチャー | 13 Ventura 以降 |
| [KeyRemapperModoki](https://github.com/nyushi/keyremappermodoki) | Space を Shift、左右の ⌘ の単押しを英数・かなに割り当て | 13 Ventura 以降 |
| [ScreenCaptureModoki](https://github.com/nyushi/screencapturemodoki) | ⌘⌥⌃A で矩形撮影し、矢印・文字・直線を加えてコピー。スクロール撮影は試験機能 | 14 Sonoma 以降 |

## インストール

[Homebrew](https://brew.sh/) を用意し、まず Tap を追加します。

```sh
brew tap nyushi/tap
```

必要なツールだけをインストールしてください。

```sh
brew install --cask nyushi/tap/i3modoki
brew install --cask nyushi/tap/imemodoki
brew install --cask nyushi/tap/launchermodoki
brew install --cask nyushi/tap/keyremappermodoki
brew install --cask nyushi/tap/screencapturemodoki
```

### インストール後

- **i3modoki**：ほかのウィンドウマネージャーを終了してから起動します。アクセシビリティが未許可の場合は[共通の案内](#アクセシビリティの許可)に従ってください。既定の設定では、許可が確認されると整列を開始します。
- **Imemodoki**：以下のコマンドで入力ソースを登録・起動し、入力メニューから Imemodoki を選びます。
  ```sh
  "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
  ```
- **LauncherModoki**：アプリケーションから起動後、⌘ Space で検索できます。Spotlight などと競合する場合は、ショートカットを調整してください。
- **KeyRemapperModoki**：Karabiner-Elements などの競合するルールを無効にしてから起動します。アクセシビリティが未許可の場合は[共通の案内](#アクセシビリティの許可)に従ってください。 許可後にキー変更を開始できることが確認されると、案内が閉じます。
- **ScreenCaptureModoki**：アプリケーションから起動し、カメラメニューで「矩形を撮影」を選びます。システム設定の「プライバシーとセキュリティ」で画面収録を許可し、必要に応じてアプリを再起動してください。スクロール撮影時のみアクセシビリティも必要です。[共通の案内](#アクセシビリティの許可)で許可した後、スクロール撮影をもう一度選んでください（自動で撮影を開始することはありません）。 [配布版](Casks/screencapturemodoki.rb) は Apple Development 署名・未公証です。

### アクセシビリティの許可

i3modoki・KeyRemapperModoki・ScreenCaptureModoki は、アクセシビリティの許可が必要な場合に共通の案内ウィンドウを表示します。

1. 案内の「アクセシビリティ設定を開く」を押し、システム設定の「プライバシーとセキュリティ」→「アクセシビリティ」で使用するアプリをオンにします。
2. 一覧にアプリがない場合は「一覧にない場合は Finder で表示」を押して場所を確認し、システム設定の一覧に追加してください。
3. 案内には許可状態が表示され、許可を検出すると自動で閉じます。「あとで」を選んだ場合は必要になったときに案内を再度開けます。

ScreenCaptureModoki の通常の矩形撮影にはアクセシビリティは不要です。画面収録の許可は別途必要です。

## アップデート

更新前に対象アプリを終了してください。Imemodoki は入力中の文字を確定してください。

```sh
brew update
brew upgrade --cask nyushi/tap/i3modoki
brew upgrade --cask nyushi/tap/launchermodoki
brew upgrade --cask nyushi/tap/keyremappermodoki
brew upgrade --cask nyushi/tap/screencapturemodoki
```

i3modoki の配置を引き継ぐ場合は、他のアプリを開いたままメニューの「Show All Windows and Quit」で終了します。

Imemodoki は更新後の入力ソース登録・再起動も必要なので、専用コマンドを使うと便利です。

```sh
brew imemodoki-update
```

Homebrew が専用コマンドの信頼確認を求めた場合は、[スクリプト](cmd/brew-imemodoki-update)の内容を確認し、信頼できる場合に限り `brew trust --command nyushi/tap/imemodoki-update` を実行してください。

詳細な使い方・設定・アンインストール手順は、上の各リポジトリの README を参照してください。

## 配布物について

各 Cask は GitHub Releases の ZIP を取得し、SHA-256 で照合します。配布版は Apple Development 署名またはアドホック署名で、Apple の公証を受けていないものがあります。macOS が初回起動を制限する場合があるため、最新の署名状況と注意事項は [Casks](Casks/) および各リポジトリのリリース案内を確認してください。

Homebrew に信頼確認を求められたときは、対象の Cask の内容を確認し、信頼できる場合に限って承認してください。
