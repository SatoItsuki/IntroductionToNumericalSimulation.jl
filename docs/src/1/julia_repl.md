# REPL（Read-Eval-Print Loop）の起動

* コマンドプロンプト，あるいはターミナルで`julia`と実行すると[REPL](https://docs.julialang.org/en/v1/stdlib/REPL/#The-Julia-REPL)が開けます。
* `exit()`，もしくは`Ctrl + D`で抜けられます。

```
$ julia # ここでjuliaを実行

               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.11.5 (2025-04-14)
 _/ |\__'_|_|_|\__'_|  |  Official https://julialang.org/ release
|__/                   |

julia>
```

## REPLとは？

高機能な関数電卓のようなもので，

1. キーボードから入力したコードを
2. すぐに読み取って（*Read*）
3. その場で実行（*Eval*）し，
4. 結果を表示（*Print*）して，
5. また次の入力を待つ（*Loop*）仕組み

## 実際に入力してみよう

```@repl
1 + 2
1 - 2
2 * 3
3 / 2
exp(1)
log(exp(1))
log(-1) # エラー文の意味がわからなければ，ググるかChatGPTに聞く
```

!!! tip
    * 上矢印でこれまでのコマンドを遡れます（履歴機能）。
    * 何か入力してから上矢印を押せば絞り込みも可能です。
        * 例えば，`e`を押して上矢印を押すと，`exp(1)`など`e`から始まるコマンドのみ表示されます。
