# なでしこ3 Windows版 開発ドキュメント

## ランチャーのビルドと確認

`build` サブコマンドに対応した Windows 版 [gonako-gui](https://github.com/kujirahand/nadesiko3go/releases) と Microsoft Edge WebView2 Runtime を用意します。リポジトリのルートで次を実行します。

```powershell
gonako-gui build launcher.nako3 --out start.exe
.\start.exe
```

Web版や Node.js 版 CLI の確認には、[Node.js の LTS 版](https://nodejs.org/en/download)と npm が必要です。ランチャーで「Web版を実行」を初めて選ぶと、npm が依存モジュールを取得します。CLI を直接確認する場合は次を実行します。

```powershell
npm.cmd install
.\bin\cnako3.bat --version
```

## なでしこ3の依存バージョンを更新する

リポジトリのルートで `npm.cmd install nadesiko3@latest` を実行します。Web版の起動と CLI のバージョンを確認し、`package.json` の変更をコミットします。

## Windows ZIP を作成する

生成した `start.exe`、`bin` フォルダー、`package.json` を ZIP 内の同じ階層に配置し、Windows 用の配布 ZIP としてリリースに添付します。実行ファイルの生成物は Git の管理対象外です。
