# Visual Studio Code (VS Code)

## VS Codeとは

**VS Code（Visual Studio Code）**は，マイクロソフトが提供している**無料のプログラミング用エディタ**です。
多くのプログラミング言語に対応しており，初心者でも扱いやすいため，学習や開発の場で広く使われています。

---

### 主な特徴

#### ● 複数の言語に対応  
Juliaだけでなく，Python，JavaScript，C，HTML，Javaなど，さまざまな言語を1つのエディタで扱うことができます。

#### ● 開発を助ける基本機能  
* **構文の強調表示**：コードに自動で色がつき，見やすくなる
* **自動補完**：入力中に候補が表示され，効率的に書ける
* **エラーチェック**：記述ミスをその場で知らせてくれる

#### ● 拡張機能でカスタマイズ可能  
拡張機能（Extension）を追加することで，必要に応じて機能を増やすことができます。

例：
* エディタの日本語化
* [Git](https://ja.wikipedia.org/wiki/Git)との連携（バージョン管理）
* [Jupyter](https://ja.wikipedia.org/wiki/Project_Jupyter)ノートブックの実行
* AIアシスタントとの連携

!!! info "VS Code以外の選択肢"
    VS Codeの他にも様々なエディタがあります。他のエディタとしては，軽量で高速な[Sublime Text](https://www.sublimetext.com)，カスタマイズ性の高い[Pulsar](https://github.com/pulsar-edit/pulsar)，ターミナル上で操作できる[Vim](https://ja.wikipedia.org/wiki/Vim)や[Emacs](https://ja.wikipedia.org/wiki/Emacs)などが挙げられます。どのエディタを使うかは用途や好みによって異なります（ちなみに私は普段 Vim を使っています）。ただし，この授業では，初心者から上級者まで扱いやすく，拡張機能も豊富な**VS Code の使用を前提**として解説を進めます。他のエディタを使用する場合は，操作手順や設定方法が一部異なる点にご注意ください。

---

## VS Codeのインストール

[公式ホームページ](https://code.visualstudio.com)にアクセスしてダウンロード・インストールします。

![](vscode.png)

## 拡張機能のインストール

!!! warning
    拡張機能にはインストール後VS Code の再起動が必要なものもあります。

### VS Codeの日本語化（必要な人だけ）

![](vscode_japanese.png)

### VS CodeにJuliaの拡張機能をインストール

![](vscode_julia.png)

## VS Codeの基本的な使い方

###### 1. まずは，ソースコードを保存するフォルダを好きなところに作成する

* 例えば，デスクトップに`julia_programming`など。

###### 2. 次に，VS Codeで作成したフォルダを開く（警告が出たら許可する）

![](vscode_openfolder.png)
![](vscode_openfolder_warning.png)

###### 3. 新規ファイルを作成する

* ファイルの拡張子は`.jl`にします。
* 例えば，`vscode_test.jl`など。

![](vscode_newfile.png)

###### 4. プログラムを実行する

再生ボタンを押せばファイルの内容が上から順に全て実行されます。
![](vscode_evalfile.png)

ソースコードの行で`Shift + Enter`を押して1行ずつ手動で実行することもできます。
![](vscode_evalline.png)
