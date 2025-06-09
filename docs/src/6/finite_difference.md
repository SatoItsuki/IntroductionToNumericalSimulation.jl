# 有限差分法

## 1. 有限差分法とは？

有限差分法（Finite Difference Method, FDM）は **微分方程式（PDE）** を数値的に解くために連続な微分を **差分式** に置き換える方法です。

## 2. 1階微分の差分近似

#### 1階微分の定義

```math
\frac{\mathrm{d}f}{\mathrm{d}x} = \lim_{\Delta x \to 0} \frac{f(x + \Delta x) - f(x)}{\Delta x}
```

---

#### 前進差分（Forward Difference）

```math
\left. \frac{\mathrm{d}f}{\mathrm{d}x} \right|_{x=x_i} \approx \frac{f(x_i+\Delta{x}) - f(x_i)}{\Delta x} = \frac{f(x_{i+1}) - f(x_i)}{\Delta x}
```

```@raw html
<div align="center">
  <img src="../forward_diff.svg" width="400">
</div>
```

**練習：関数 `f` に対し、点 `x_i` における前進差分による導関数の近似値を計算する関数 `dfdx_forward(f, x_i, dx)` を作成しなさい。**

```@setup dfdx_forward
function dfdx_forward(f, x_i, dx)
    (f(x_i + dx) - f(x_i)) / dx
end
```

```@example dfdx_forward
f(x) = x^2 + 2x + 3
dfdx_forward(f, 2.3, 0.5)
```

---

#### 後退差分（Backward Difference）

```math
\left. \frac{\mathrm{d}f}{\mathrm{d}x} \right|_{x=x_i} \approx \frac{f(x_i) - f(x_i-\Delta{x})}{\Delta x} = \frac{f(x_i) - f(x_{i-1})}{\Delta x}
```

```@raw html
<div align="center">
  <img src="../backward_diff.svg" width="400">
</div>
```

**練習：関数 `f` に対し、点 `x_i` における後退差分による導関数の近似値を計算する関数 `dfdx_backward(f, x_i, Δx)` を作成しなさい。**

```@setup dfdx_backward
function dfdx_backward(f, x_i, dx)
    (f(x_i) - f(x_i - dx)) / dx
end
```

```@example dfdx_backward
f(x) = x^2 + 2x + 3
dfdx_backward(f, 2.3, 0.5)
```

---

#### 中央差分（Central Difference）

```math
\left. \frac{\mathrm{d}f}{\mathrm{d}x} \right|_{x=x_i} \approx \frac{f(x_i+\Delta{x}) - f(x_i-\Delta{x})}{2\Delta x} = \frac{f(x_{i+1}) - f(x_{i-1})}{2\Delta x}.
```

```@raw html
<div align="center">
  <img src="../central_diff.svg" width="400">
</div>
```

**練習：関数 `f` に対し、点 `x_i` における中央差分による導関数の近似値を計算する関数 `dfdx_central(f, x_i, Δx)` を作成しなさい。**

```@setup dfdx_central
function dfdx_central(f, x_i, dx)
    (f(x_i + dx) - f(x_i - dx)) / 2dx
end
```

```@example dfdx_central
f(x) = x^2 + 2x + 3
dfdx_central(f, 2.3, 0.5)
```

---

#### 【まとめ】1階微分の差分近似

| 近似方法 | 公式 | 精度 |
|--------------|-----------------------------|----------------|
| 前進差分 | $\displaystyle \frac{f(x_{i+1}) - f(x_i)}{\Delta x}$ | 1次精度 |
| 後退差分 | $\displaystyle \frac{f(x_i) - f(x_{i-1})}{\Delta x}$ | 1次精度 |
| 中央差分 | $\displaystyle \frac{f(x_{i+1}) - f(x_{i-1})}{2\Delta x}$ | 2次精度 |

!!! info
    n次精度とは離散化の幅 $\Delta{x}$ を $1/m$ にすると，誤差が $(1/m)^n$ になるということです（例：2次精度は幅を1/2にすると誤差は1/4になる）。このとき，1次精度，2次精度は$\textrm{log}$--$\textrm{log}$ のグラフでプロットすると，それぞれ傾きが $1,2$ になります。

    ```@setup dfdx_accuracy
    function dfdx_forward(f, x_i, dx)
        (f(x_i + dx) - f(x_i)) / dx
    end
    function dfdx_backward(f, x_i, dx)
        (f(x_i) - f(x_i - dx)) / dx
    end
    function dfdx_central(f, x_i, dx)
        (f(x_i + dx) - f(x_i - dx)) / 2dx
    end
    ```

    ```@example dfdx_accuracy
    using Plots

    f(x) = exp(x^2)
    dfdx(x) = 2x*exp(x^2) # 解析解

    x_i = rand()
    dxs = [1.0, 0.5, 0.25, 0.125, 0.0625, 0.03125, 0.015625]

    plot(xaxis = :log10, yaxis = :log10, xlabel = "1/dx", ylabel = "Error")
    plot!(1 ./ dxs, @. abs(dfdx_forward(f, x_i, dxs) - dfdx(x_i)); label = "forward", markershape = :circle)
    plot!(1 ./ dxs, @. abs(dfdx_backward(f, x_i, dxs) - dfdx(x_i)); label = "backward", markershape = :circle)
    plot!(1 ./ dxs, @. abs(dfdx_central(f, x_i, dxs) - dfdx(x_i)); label = "central", markershape = :circle)
    ```

---

## 3. 2階微分の差分近似

#### 2階微分の定義

```math
\frac{\mathrm{d}^2 f}{\mathrm{d}x^2} = \frac{\mathrm{d}}{\mathrm{d}x} \biggl( \frac{\mathrm{d}f}{\mathrm{d}x} \biggr)
```

---

#### 1階差分をさらに差分化

1階差分（中央差分）：

```math
\left. \frac{\mathrm{d}f}{\mathrm{d}x} \right|_{x=x_{i+1/2}} \approx \frac{f(x_{i+1}) - f(x_i)}{\Delta x}, 
\quad
\left. \frac{\mathrm{d}f}{\mathrm{d}x} \right|_{x=x_{i-1/2}} \approx \frac{f(x_i) - f(x_{i-1})}{\Delta x}
```

これを差分化すると：

```math
\left. \frac{\mathrm{d}^2 f}{\mathrm{d}x^2} \right|_{x=x_i}
\approx \frac{ \frac{f(x_{i+1}) - f(x_i)}{\Delta x} - \frac{f(x_i) - f(x_{i-1})}{\Delta x} }{\Delta x}
= \frac{f(x_{i+1}) - 2f(x_i) + f(x_{i-1})}{\Delta x^2}
```

```@raw html
<div align="center">
  <img src="../second_diff.svg" width="500">
</div>
```
