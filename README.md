# nyushi/homebrew-tap

macOS 向けの小さなツール「modoki（もどき）シリーズ」と、そのほかの自作ツールを Homebrew からインストールできる Tap です。普段使う道具を、自分に必要な機能に絞って作っています。

## modoki シリーズ

すべて Apple Silicon 搭載の Mac 向けです。画面は短い英語表記と macOS 標準の操作部品を基本とし、システムのライト・ダーク表示に合わせます。メニューバーのアイコンは統一感のあるモノクロの SF Symbols を基本に、状態やワークスペースの情報も維持しています。 Finder や Dock のアプリアイコンは濃紺の角丸タイルと機能を表す色付きの線画で統一しています。

| ツール | 概要 | 対応 macOS |
| --- | --- | --- |
| [i3modoki](https://github.com/nyushi/i3modoki) | タイル型ウィンドウマネージャー。10 個のワークスペースをキーボードとマウスで操作 | 13 Ventura 以降 |
| [Imemodoki](https://github.com/nyushi/imemodoki) | ライブ変換・個人辞書を備えた日本語 IME。音声入力（macOS 26 以降）やオプションの MCP 連携にも対応 | 15 Sequoia 以降 |
| [LauncherModoki](https://github.com/nyushi/launchermodoki) | ⌘ Space でアプリを検索・起動するランチャー | 13 Ventura 以降 |
| [KeyRemapperModoki](https://github.com/nyushi/keyremappermodoki) | Space を Shift、左右の ⌘ の単押しを英数・かなに割り当て | 13 Ventura 以降 |
| [KeySoundModoki](https://github.com/nyushi/keysoundmodoki) | 入力監視で打鍵音を再生。無音時は音声エンジンを停止 | 13 Ventura 以降 |
| [ScreenCaptureModoki](https://github.com/nyushi/screencapturemodoki) | ⌘⌥⌃A で矩形撮影し、矢印・文字・直線を加えてコピー。スクロール撮影は試験機能 | 14 Sonoma 以降 |
| [DisplayManagerModoki](https://github.com/nyushi/displaymanagermodoki) | メニューバーからディスプレイのオン・オフ、解像度、明るさを操作 | 13 Ventura 以降 |
| [NoSleepModoki](https://github.com/nyushi/nosleepmodoki) | 必要な間だけアイドルスリープを防止。時間指定・画面維持にも対応 | 13 Ventura 以降 |

## その他のツール

| ツール | 概要 | 対応 macOS |
| --- | --- | --- |
| [Ordo](https://github.com/nyushi/ordo) | Org-mode ファイルをすべての Space にフローティング表示するスクラッチパッド | 13 Ventura 以降（Apple Silicon） |
| [27M2V Display Switch](Casks/27m2v-display-switch.rb) | INNOCN 27M2V ディスプレイをメニューバーからオン・オフする専用ツール | 13 Ventura 以降（Apple Silicon） |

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
brew install --cask nyushi/tap/keysoundmodoki
brew install --cask nyushi/tap/screencapturemodoki
brew install --cask nyushi/tap/displaymanagermodoki
brew install --cask nyushi/tap/nosleepmodoki
```

その他のツール：

```sh
brew install --cask nyushi/tap/ordo
brew install --cask nyushi/tap/27m2v-display-switch
```

### インストール後

- **i3modoki**：ほかのウィンドウマネージャーを終了してから起動します。アクセシビリティが未許可の場合は[共通の案内](#アクセシビリティの許可)に従ってください。既定の設定では、許可が確認されると整列を開始します。
- **Imemodoki**：以下のコマンドで入力ソースを登録・起動し、入力メニューから Imemodoki を選びます。
  ```sh
  "$HOME/Library/Input Methods/Imemodoki.app/Contents/MacOS/Imemodoki" --setup
  ```
- **LauncherModoki**：アプリケーションから起動後、⌘ Space で検索できます。Spotlight などと競合する場合は、ショートカットを調整してください。
- **KeyRemapperModoki**：Karabiner-Elements などの競合するルールを無効にしてから起動します。アクセシビリティが未許可の場合は[共通の案内](#アクセシビリティの許可)に従ってください。 許可後にキー変更を開始できることが確認されると、案内が閉じます。
- **KeySoundModoki**：アプリケーションから起動し、「プライバシーとセキュリティ」→「入力監視」で許可してください。旧アドホック署名版・ほかの打鍵音アプリは終了してから起動します。個人用に取り込んだ音源は Application Support に保持され、配布物には含まれません。
- **ScreenCaptureModoki**：アプリケーションから起動し、カメラメニューで「Capture Region…」を選びます。システム設定の「プライバシーとセキュリティ」で画面収録を許可し、必要に応じてアプリを再起動してください。スクロール撮影時のみアクセシビリティも必要です。[共通の案内](#アクセシビリティの許可)で許可した後、「Capture Scrolling Window…」をもう一度選んでください（自動で撮影を開始することはありません）。 [配布版](Casks/screencapturemodoki.rb) は Apple Development 署名・未公証です。
- **DisplayManagerModoki**：アプリケーションから起動し、メニューバーのディスプレイアイコンを開きます。画面のオン・オフやハードウェアの明るさ調整は macOS と接続機器に依存します。旧版の DisplayManager は終了してから起動してください。
- **NoSleepModoki**：アプリケーションから起動し、メニューバーのカップアイコンを開きます。起動すると既定でシステムのアイドルスリープ防止が有効になり、画面は通常どおりスリープします。「Turn Off」で現在の防止を解除し、「Enable on Launch」のチェックを外すと次回起動時は OFF になります。解除後は「For 15 Minutes」「For 1 Hour」「Until Turned Off」で開始できます。画面のスリープも防止する場合は、開始前に「Keep Display Awake」を選んでください。
- **Ordo**：初回起動時に `~/Documents/Ordo/main.org` が作られます。メニューバーからフローティングパネルを開き、好きなエディタでファイルを編集できます。
- **27M2V Display Switch**：アプリケーションから起動し、メニューバーから対象ディスプレイをオン・オフします。INNOCN 27M2V 専用です。複数ディスプレイの汎用的な操作には DisplayManagerModoki を参照してください。

### ログイン時の自動起動

- i3modoki、KeyRemapperModoki、KeySoundModoki、ScreenCaptureModoki、DisplayManagerModoki、NoSleepModoki は各メニューの **Launch at Login**、LauncherModoki は **Open at Login** から macOS 標準のログイン項目を設定できます。
- Imemodoki は入力ソースとして選択すると macOS が起動します。ABC 選択時からの音声入力など、先に常駐させたい場合は Imemodoki の入力メニューの **Launch at Login** を選べます。Input Methods フォルダからの登録・ログイン時起動は実機未検証です。登録できない場合はログイン後に入力ソースを一度選択してください。
- 初回は自動登録しません。必要なアプリだけ明示的に登録し、承認が必要な場合はシステム設定の「一般」→「ログイン項目と機能拡張」で許可してください。登録前にアプリを常用する場所へ置いてください。
- NoSleepModoki はログイン起動時も既定でシステムのアイドルスリープ防止を有効にします（「Enable on Launch」で解除可能）。ScreenCaptureModoki は自動撮影しません。

### アクセシビリティの許可

i3modoki・KeyRemapperModoki・ScreenCaptureModoki は、アクセシビリティの許可が必要な場合に共通の案内ウィンドウを表示します。

1. 案内の「Open System Settings」を押し、システム設定の「プライバシーとセキュリティ」→「アクセシビリティ」で使用するアプリをオンにします。
2. 一覧にアプリがない場合は「Show in Finder」を押して場所を確認し、システム設定の一覧に追加してください。
3. 案内には許可状態が表示され、許可を検出すると自動で閉じます。「Not Now」を選んだ場合は必要になったときに案内を再度開けます。

ScreenCaptureModoki の通常の矩形撮影にはアクセシビリティは不要です。画面収録の許可は別途必要です。

## アップデート

更新前に対象アプリを終了してください。Imemodoki は入力中の文字を確定してください。

```sh
brew update
brew upgrade --cask nyushi/tap/i3modoki
brew upgrade --cask nyushi/tap/launchermodoki
brew upgrade --cask nyushi/tap/keyremappermodoki
brew upgrade --cask nyushi/tap/keysoundmodoki
brew upgrade --cask nyushi/tap/screencapturemodoki
brew upgrade --cask nyushi/tap/displaymanagermodoki
brew upgrade --cask nyushi/tap/nosleepmodoki
brew upgrade --cask nyushi/tap/ordo
brew upgrade --cask nyushi/tap/27m2v-display-switch
```

i3modoki の配置を引き継ぐ場合は、他のアプリを開いたままメニューの「Show All Windows and Quit」で終了します。

Imemodoki は更新後の入力ソース登録・再起動も必要なので、専用コマンドを使うと便利です。

```sh
brew imemodoki-update
```

Homebrew が専用コマンドの信頼確認を求めた場合は、[スクリプト](cmd/brew-imemodoki-update)の内容を確認し、信頼できる場合に限り `brew trust --command nyushi/tap/imemodoki-update` を実行してください。

詳細な使い方・設定・アンインストール手順は、上の各リポジトリの README を参照してください。

## 配布物について

各 Cask は GitHub Releases の ZIP を取得し、SHA-256 で照合します。modoki シリーズの現在の配布版はすべて Apple Development 署名で、Apple の公証は受けていません。Ordo と 27M2V Display Switch の現在の配布版はアドホック署名です（Apple の開発者証明書による署名ではありません）。macOS が初回起動を制限する場合があるため、最新の署名状況と注意事項は [Casks](Casks/) および各リポジトリのリリース案内を確認してください。

Homebrew に信頼確認を求められたときは、対象の Cask の内容を確認し、信頼できる場合に限って承認してください。
