# なでしこ3 Windows版 開発ドキュメント

なでしこ3の配布時の依存バージョンを更新するには、`npm install nadesiko3@latest` を実行し、`package.json` の変更をコミットしてください。

## ランチャーのビルド

`build` サブコマンドに対応した Windows 版 [gonako-gui](https://github.com/kujirahand/nadesiko3go/releases) を用意し、リポジトリのルートで次のコマンドを実行します。

```powershell
gonako-gui build launcher.nako3 --out start.exe
```

生成される `start.exe` は Git の管理対象外です。リリース用の Windows ZIP には `start.exe`、`bin`、`package.json` を含めてください。Web版の初回起動時に npm が依存モジュールを取得します。
