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

- **i3modoki**：ほかのウィンドウマネージャーを終了してから起動し、システム設定の「プライバシーとセキュリティ」→「アクセシビリティ」で許可してください。
- **Imemodoki**：以下のコマンドで入力ソースを登録・起動し、入力メニューから Imemodoki を選びます。
  ```sh
  "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
  ```
- **LauncherModoki**：アプリケーションから起動後、⌘ Space で検索できます。Spotlight などと競合する場合は、ショートカットを調整してください。
- **KeyRemapperModoki**：Karabiner-Elements などの競合するルールを無効にし、起動後にアクセシビリティを許可してください。
- **ScreenCaptureModoki** はアプリケーションから起動し、カメラメニューで「矩形を撮影」を選びます。システム設定の「プライバシーとセキュリティ」で画面収録を許可し、必要に応じてアプリを再起動してください。スクロール撮影時のみアクセシビリティも必要です。[配布版](Casks/screencapturemodoki.rb) は Apple Development 署名・未公証です。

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
