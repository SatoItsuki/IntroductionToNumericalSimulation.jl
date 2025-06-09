# 有限差分法による浸透流シミュレーション

## 支配方程式を解くという意味は？

ここでは，以下のような浸透流の問題を考えます。

```@raw html
<div align="center">
  <img src="../seepage.svg" width="700">
</div>
```

浸透流問題における水頭を$\phi$とすると，ラプラス方程式を差分化すると以下のように表されます。

```math
\phi_{i,j} = \frac{\phi_{i-1,j} + \phi_{i+1,j} + \phi_{i,j-1} + \phi_{i,j+1}}{4}
```

```@raw html
<div align="center">
  <img src="../laplace_inside.svg" width="300">
</div>
```

浸透流が上の式に支配されているということは，解析内のどこのセルの水頭$\phi_{i,j}$も上式が満たされる必要があることを意味します。
これは，以下のように，**全てのセルの水頭に対する方程式を同時に満たす**必要があることを意味します。
これは，数学的に連立方程式を解くことに他なりません。

```math
\begin{aligned}
4\phi_{2,2} - \phi_{1,2} - \phi_{3,2} - \phi_{2,1} - \phi_{2,3} &= 0 \\
4\phi_{3,2} - \phi_{2,2} - \phi_{4,2} - \phi_{3,1} - \phi_{3,3} &= 0 \\
4\phi_{4,2} - \phi_{3,2} - \phi_{5,2} - \phi_{4,1} - \phi_{4,3} &= 0 \\
\vdots \\
4\phi_{7,3} - \phi_{6,3} - \phi_{8,3} - \phi_{7,2} - \phi_{7,4} &= 0 \\
\vdots \\
\end{aligned}
```

なお，境界は特別な処理が必要なので，上式からは除いています。

## 境界条件

### 流量ゼロ（ノイマン境界条件）

境界で水の出入りが全くない場合，その境界では流量をゼロとみなすノイマン境界条件を与えます。
水の流れは，動水勾配に従うので，動水勾配が生じないように境界セルには水頭を設定する必要があります。

```@raw html
<div align="center">
  <img src="../laplace_neumann.svg" width="300">
</div>
```

### 既知水頭（ディリクレ境界条件）

水頭の値が既知の境界条件は，その境界に直接水頭の値を入力することで設定します。

```@raw html
<div align="center">
  <img src="../laplace_dirichlet.svg" width="400">
</div>
```

## 行列を使った解き方

上記の連立方程式を，行列に直すと以下のように表されます。
よって，下図のように $\bm{A} \bm{x} = \bm{b}$ の形式で行列 $\bm{A}$ とベクトル $\bm{b}$ を作成し，ベクトル $\bm{x}$ を求めることでラプラス方程式を満足する解を得ることができます。

```@raw html
<div align="center">
  <img src="../linsolve.svg" width="800">
</div>
```

## 練習

**1. 以下のソースコードを完成させ，ラプラス方程式を解きなさい**

```@example laplace
using Plots

function main()
    nx = 100    # x方向の分割数
    ny = 40     # y方向の分割数
    N = nx * ny # 自由度の数
    A = zeros(N, N) # 行列A
    b = zeros(N)    # 右辺のベクトルb

    # (i,j) から行列計算に用いるインデックスを計算する関数
    linear_index(i,j) = (j-1) * nx + i

    for j in 1:ny, i in 1:nx
        k = linear_index(i, j)

        if i == 1 # 左端: Neumann ∂ϕ/∂x = 0
            A[k, k] = 1.0
            A[k, linear_index(i+1, j)] = -1.0
            b[k] = 0.0
        elseif i == nx # 右端: Neumann ∂ϕ/∂x = 0
            A[k, k] = 1.0                     # hide
            A[k, linear_index(i-1, j)] = -1.0 # hide
            b[k] = 0.0                        # hide
            #
            # ここは自分で書く
            #
        elseif j == 1 # 下端: Neumann ∂ϕ/∂y = 0
            A[k, k] = 1.0
            A[k, linear_index(i, j+1)] = -1.0
            b[k] = 0.0
        elseif j == ny # 上端：Dirichlet（左/右30列）と中央Neumann
            if i <= 30 # 左のDirichlet
                A[k, k] = 1.0
                b[k] = 10.0
            elseif i >= 70 # 右のDirichlet
                A[k, k] = 1.0 # hide
                b[k] = 1.0    # hide
                #
                # ここは自分で書く
                #
            else # 中央のNeumann
                A[k, k] = 1.0                     # hide
                A[k, linear_index(i, j-1)] = -1.0 # hide
                b[k] = 0.0                        # hide
                #
                # ここは自分で書く
                #
            end
        else # 境界以外の内部のセル
            A[k, linear_index(i+1, j)] = 1.0 # hide
            A[k, linear_index(i-1, j)] = 1.0 # hide
            A[k, linear_index(i, j+1)] = 1.0 # hide
            A[k, linear_index(i, j-1)] = 1.0 # hide
            A[k, k] = -4.0                   # hide
            #
            # ここは自分で書く
            #
        end
    end

    ϕ = A \ b          # 連立方程式を解く
    reshape(ϕ, nx, ny) # (i,j) でアクセスできる形に戻す
end

ϕ = main()

contour(ϕ', aspect_ratio=1, color=:coolwarm, levels=50, xlims=(0,100), ylims=(0,40))
```

---

**2. 以下のソースコードを完成させ，動水勾配のベクトルを描きなさい**

```@example laplace
function plot_stream_from_potential!(ϕ)
    nx, ny = size(ϕ)
    u = zeros(nx, ny) # x方向の勾配
    v = zeros(nx, ny) # y方向の勾配

    # 中央差分で水頭の勾配を求める
    xrng = 2:4:nx-1 # 動水勾配を計算するセル（x方向）
    yrng = 2:4:ny-1 # 動水勾配を計算するセル（y方向）
    for j in yrng, i in xrng
        u[i,j] = (ϕ[i+1,j] - ϕ[i-1,j]) / 2 # hide
        v[i,j] = (ϕ[i,j+1] - ϕ[i,j-1]) / 2 # hide
        #
        # ここは自分で書く
        #
    end

    # 矢印プロット（quiver）
    quiver!(repeat(1:nx, 1, ny)[xrng,yrng], repeat((1:ny)', nx, 1)[xrng,yrng], quiver=(-u[xrng,yrng],-v[xrng,yrng]), color=:black, aspect_ratio=1, arrow=:filled)
end

plot_stream_from_potential!(ϕ)
```
