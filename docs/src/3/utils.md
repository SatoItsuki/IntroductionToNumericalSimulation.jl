# Juliaの便利な機能・関数の紹介

*シミュレーションをするにあたって覚えておくと便利な機能・関数*

## Unicodeの入力

* Juliaではユニコードがそのまま使える（リストは[こちら](https://docs.julialang.org/en/v1/manual/unicode-input/)）
* 必ずバックスラッシュ`\`から始まる（Windowsは円マーク）。
* 文字を入力したら最後に`Tab`を押すと変換される。

```julia
\alpha[Tab] → α
\beta[Tab] → β
\gamma[Tab] → γ
\theta[Tab] → θ
\sqrt[Tab] → √ # sqrtと同じ
\pi[Tab] → π # piと同じ
```

`√`や`π`はそのまま使える。

```@repl
√(2)
π
```

## 数式を数式らしくコードにできる

* `数字 * 文字`は`*`が省ける

```@repl
x = 3
2x^2 - 3x + 2
x^2 / 3x # x^2 / (3*x) じゃなくてOK。でも間違いやすいので注意。
```

* `√`は括弧を省略すると次の一文字だけ引数になる

```@repl
x = 4
√x # √(x)
√4x # √(4) * x
```

## その他の便利な機能・関数

```@repl
1:5 # 1から5までの整数のベクトル（のようなもの）
collect(1:5) # collectはベクトルのようなものをベクトルにする
0:0.1:5 # start:step:stop の形でstartからstopまでをstepで区切ったベクトル（のようなもの）を作る
collect(0:0.1:5) # collectするとどんな配列か分かりやすい
range(0, 5, step=0.1) # 0:0.1:5と同じ
range(0, 5, length=11) # rangeは配列の長さを指定できる
collect(ans) # ansは前のREPLの結果を保持している
reshape(1:9, 3, 3) # reshapeは配列の要素の数を変えずに形を変えれる
rand(3,2) # randは引数で配列のサイズを指定して乱数を発生させる
rand(3,2,3) # どんなサイズでもOK
zeros(3,3) # zerosは0で埋まった配列を作る
length(rand(2,3)) # lengthは配列の要素の数を返す
size(rand(2,3)) # sizeは配列のサイズを返す
println(2) # 値を表示できる。計算途中の値を表示したいときに便利。
@show x = 1 + 2 # @show でも可能。よりわかりやすく表示する。
"好きな言葉を書ける" # ダブルクォーテーションで文字列を作れる
```
