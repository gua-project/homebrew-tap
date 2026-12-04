# Gua Homebrew tap

Gua の macOS 向けコマンドラインツールの配布元です。Gua QA の最初の安定版が公開されると、次のコマンドで Apple Silicon・Intel の Mac にインストールできます。

```sh
brew install gua-project/tap/gua-qa
gua-qa --version
```

CLI は .NET ランタイムを同梱しています。UI テスト DLL を実行する場合は .NET 10 SDK もインストールしてください。[Gua QA の使い方](https://github.com/gua-project/gua-qa)

更新ワークフローは6時間ごとに Gua QA の最新の安定版 Release を確認します。「Sync Gua QA」から手動でも実行できます。
