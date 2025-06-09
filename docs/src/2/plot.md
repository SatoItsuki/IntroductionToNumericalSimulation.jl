# Plotsパッケージ

## Plotsの基本的な使い方

Plotsパッケージを使えばJuliaで簡単にグラフがプロットできます。

```@repl plot
using Plots
plot([1,2,3,4], [1,4,2,5]) # x, yの順に渡す
savefig("plot1.svg"); nothing # hide
```

![](plot1.svg)

```@repl plot
x = 0:0.1:20 # [0.0, 0.1, 0.2, ..., 20.0] と同じ
y = sin.(x) # xの買う要素にsinを適用して新しいベクトルを作る
plot(x, y)
savefig("plot2.svg"); nothing # hide
```

![](plot2.svg)

```@repl plot
plot(x, exp) # plot(x, exp.(x))と同じ（片方に関数だけ渡すこともできる）
savefig("plot3.svg"); nothing # hide
```

![](plot3.svg)


```@repl plot
plot(x, sin)
plot!(x, cos) # plot! を使えば重ねて描画できる
savefig("plot4.svg"); nothing # hide
```

![](plot4.svg)

!!! tip
    アニメーションの作成は，[関数・条件分岐・ループの基礎](@ref)で出てきます。

## 練習

```@setup exercise
using Plots
```

---

**1. ``y=x``を-10から10の範囲でプロットしなさい**

!!! details "答え"
    ```@repl exercise
    x = -10:0.1:10
    plot(x, x)
    savefig("plot5.svg"); nothing # hide
    ```
    ![](plot5.svg)

---

**2. 1のプロットに``y=2x^2-20``のグラフを重ねなさい**

!!! details "答え"
    ```@repl exercise
    plot!(x, @. 2x^2 - 20)
    savefig("plot6.svg"); nothing # hide
    ```
    ![](plot6.svg)

    `@.`が何かわからない場合は[Juliaの強力なブロードキャスト](@ref)参照
