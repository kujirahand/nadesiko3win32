# なでしこ3 Windows版 開発ドキュメント

なでしこ3 最新版にアップデートするには?

- (1) package.json を編集して dependencies の nadesiko3 を最新版に更新
- (2) npm install を実行
- (3) setup/make_node_modules_7z.bat を実行
- (4) git commit -a / git push を実行

## ランチャーのビルド

`build` サブコマンドに対応した Windows 版 [gonako-gui](https://github.com/kujirahand/nadesiko3go/releases) を用意します。

```powershell
.\setup\build-launcher.bat
```

`gonako-gui.exe` が PATH にない場合は、第1引数にその実行ファイルのパスを渡します。生成される `launcher.exe` は Git の管理対象外です。リリース時は、生成したランチャーを `bin` と `setup` がある階層に置いた Windows 用 ZIP をリリースに添付してください。
