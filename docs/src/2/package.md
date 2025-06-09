# Juliaのパッケージ

## パッケージとは

他の人が作った便利な**関数**や**ツール**をまとめたもの

* 線形代数：`LinearAlgebra`
* 統計処理：`Statistics`
* 画像処理：`Images`
* グラフ：`Plots`，`Makie`
* 自動微分：`ForwardDiff`，`Zygote`

## パッケージモード

Juliaでのパッケージの確認・追加・削除はパッケージモードが便利。
REPLで`]`を入力するとパッケージモードに入れます。

```julia
julia> ]を入力すると

(@v.11) pkg> こうなる
```

| 項目 | コマンド |
|:-----|:---------|
|インストールされているパッケージの確認| `(@v.11) pkg> status`|
|インストールされているパッケージの更新| `(@v.11) pkg> update`|
|パッケージの追加| `(@v.11) pkg> add Plots`|
|パッケージの削除| `(@v.11) pkg> remove Plots`|

!!! tip
    `LinearAlgebra`や`Statistics`はJuliaの標準パッケージでインストールしなくても使える。

## パッケージのロード

パッケージを使うには`using`コマンドを用いる。同じREPL内であれば一度実行するだけでOK。

```@repl
using LinearAlgebra
```


## 練習

```@setup exercise
using LinearAlgebra
```

パッケージ`LinearAlgebra`を用いて以下を解きなさい。

---

**1. `[1,2,3]`と`[4,5,6]`のベクトルの内積を求めなさい**

!!! details "答え"
    ```@repl exercise
    x = [1, 2, 3]
    y = [4, 5, 6]
    dot(x, y)
    ```

---

**2. 次の行列のトレース（対角要素の和）を求めなさい**

```math
A = \begin{Bmatrix}
1 & 2 & 3 \\
4 & 5 & 6 \\
7 & 8 & 9
\end{Bmatrix}
```

!!! details "答え"
    ```@repl exercise
    A = [1 2 3
         4 5 6
         7 8 9]
    tr(A)
    ```

---

**3. `inv`を使わずに次の連立方程式を解きなさい**

```math
\begin{aligned}
  3x - 2y + z &= 3 \\
  2x + 3y - z &= 1 \\
  x - y - z &= 4
\end{aligned}
```

!!! details "答え"
    ```@repl exercise
    A = [3 -2  1
         2  3 -1
         1 -1 -1]
    b = [3, 1, 4]

    x = A \ b # バックスラッシュを使う（invより高速）

    A * x # 解が正しいか検算
    ```
