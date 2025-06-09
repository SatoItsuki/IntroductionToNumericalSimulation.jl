# 演習：ボールの自由落下シミュレーション

ボールの自由落下の運動は，重力加速度``g``より，ボールの加速度``a=-g``の両辺を時間積分して以下のように得られます（鉛直上向きが正）。

```math
\begin{aligned}
v &= v_0 - gt \\
y &= y_0 + v_0 t - \frac{1}{2}gt^2
\end{aligned}
```

ここで，``t``は時刻，``v``は速度，``v_0``は初期速度，``y``は高さ，``y_0``は初期高さを表します。

* 自由落下の問題では上記のような理論解が簡単に求まりますが，複雑な問題では理論解を得ることはできず，近似的に解を得る必要があります。
* 本例題でも近似的に解を求める練習を行います。

---

## 時間離散化

本例題では，[オイラー法（Euler method）](@ref)を用います。
オイラー法に，``a_n=-g``を代入すれば以下のような時間離散化式が得られます。

```math
\begin{aligned}
y_{n+1} &= y_n + v_{n}\Delta{t}
v_{n+1} &= v_n - g\Delta{t} \\
\end{aligned}
```

プログラムは上記の式をもとに書いていきます。

## プログラム

*ここでは，以下のプログラムを理解できるようになってもらいます。*

* `freefall.jl`と言うファイルを作成し，以下のソースコードをコピーしてください。
* その後，再生ボタンを押して実行します（[4. プログラムを実行する](@ref)参照）。

```@example
using Plots

function main() # 関数mainの作成
    g  = 9.81 # 重力加速度
    t  = 0.0  # 時刻t
    dt = 0.01 # 時間ステップ

    v = 0.0   # 速度
    y = 100.0 # 高さ

    ts = [t] # プロット用の時刻データ
    ys = [y] # プロット用の座標データ

    @gif while y ≥ 0 # y ≥ 0 の間ループし続ける
        # 各変数の更新
        t = t + dt
        y = y + v * dt
        v = v - g * dt

        # データの保存
        push!(ts, t) # tsベクトルの末尾にtを挿入
        push!(ys, y) # ysベクトルの末尾にyを挿入

        # プロット
        plot(ts, ys; xlims = (0,10), ylims = (0,150)) # xlims, ylims は描画範囲
    end every 10
end

main() # 関数mainを実行
```

!!! info
    ソースコードを書くときは，必ず`main`関数を作ってその中にプログラムを書いてください。`main`は自分の好きな名前に変更しても構いません。


## 問題

---

**1. 2次元への拡張**

* 上のプログラムを参考にして，2次元の問題に書きかえなさい。
* ``x=0, y=0``の位置から``v=[31.3,31.3]~\textrm{m/s}``の初速度でボールを投げ，およそ``x=200~\textrm{m}``の位置で落下することを確認しなさい。

```@example
using Plots                                                                # hide
function main_2d()                                                         # hide
    g = 9.81  # 重力加速度                                                 # hide
    t = 0.0   # 時刻t                                                      # hide
    dt = 0.01 # 時間ステップ                                               # hide
                                                                           # hide
    v = [31.3, 31.3] # 速度                                                # hide
    x = [0.0, 0.0]   # 座標                                                # hide
                                                                           # hide
    xs = [x[1]] # プロット用のx座標データ                                  # hide
    ys = [x[2]] # プロット用のy座標データ                                  # hide
                                                                           # hide
    @gif while x[2] ≥ 0                                                    # hide
        # 各変数の更新                                                     # hide
        t += dt                                                            # hide
        x += v * dt                                                        # hide
        v += [0,-g] * dt                                                   # hide
                                                                           # hide
        # データの保存                                                     # hide
        push!(xs, x[1])                                                    # hide
        push!(ys, x[2])                                                    # hide
                                                                           # hide
        # プロット                                                         # hide
        plot(xs, ys, xlims=(0,300), ylims=(0,100), xlabel="x", ylabel="y") # hide
    end every 10                                                           # hide
end                                                                        # hide
main_2d()                                                                  # hide
```

---

**2. 投げる角度の変更**

* 1.で作成したプログラムを参考に，ボールの投げる角度を変更し，45°が最も遠くに飛ぶことを確認しなさい。また，30°と45°，15°と75°が同じ位置に落下することも確認しなさい。
    * `main_2d(θ)`のように関数に角度`θ`の引数を設定すると`main(30)`や`main(45)`のように簡単に比較できます。
    * 以下は，``\sqrt{v_x^2+v_y^2}=50~\textrm{m/s}``の大きさでそれぞれ15°，30°，45°，60°，75°でボールを投げた時の結果。

```@example
using Plots                                                            # hide
function main_2d(θ)                                                    # hide
    g = 9.81  # 重力加速度                                             # hide
    t = 0.0   # 時刻t                                                  # hide
    dt = 0.01 # 時間ステップ                                           # hide
                                                                       # hide
    v = 50 * [cos(deg2rad(θ)), sin(deg2rad(θ))] # 速度                 # hide
    x = [0.0, 0.0]                              # 座標                 # hide
                                                                       # hide
    xs = [x[1]] # プロット用のx座標データ                              # hide
    ys = [x[2]] # プロット用のy座標データ                              # hide
                                                                       # hide
    while x[2] ≥ 0                                                     # hide
        # 各変数の更新                                                 # hide
        t += dt                                                        # hide
        x += v * dt                                                    # hide
        v += [0,-g] * dt                                               # hide
                                                                       # hide
        # データの保存                                                 # hide
        push!(xs, x[1])                                                # hide
        push!(ys, x[2])                                                # hide
    end                                                                # hide
    xs, ys                                                             # hide
end                                                                    # hide
θs = [15, 30, 45, 60, 75]                                              # hide
data = main_2d.(θs)                                                    # hide
plt = plot(); foreach((d,θ) -> plot!(d, label="$(θ)°"), data, θs); plt # hide
```

---

**3. 空気抵抗の考慮**

* 空気抵抗$F_\mathrm{d}=kv$を考慮したオイラー法の式を導き，プログラムを書きなさい。
* ``m=1~\textrm{kg}``，``k=1~\textrm{kg/s}``としてボールを``70~\textrm{m}``の高さから自由落下させ，落下速度が終端速度``-9.81~\textrm{m/s}``に近づくことを確認しなさい。
* ``m=0.15~\textrm{kg}``，``k=0.04~\textrm{kg/s}``として，``x=0, y=0``の位置から``v=[31.3,31.3]~\textrm{m/s}``の初速度でボールを投げたとき，``x=200~\textrm{m}``の位置に届かないことを確認しなさい。

```@example
using Plots                                                                 # hide
function main_drag()                                                        # hide
    g = 9.81  # 重力加速度                                                  # hide
    t = 0.0   # 時刻t                                                       # hide
    dt = 0.01 # 時間ステップ                                                # hide
                                                                            # hide
    m = 1.0 # 質量                                                          # hide
    k = 1.0 # 空気抵抗パラメータ                                            # hide
                                                                            # hide
    v = [0.0, 0.0] # 速度                                                   # hide
    x = [0.0, 70.0] # 座標                                                  # hide
                                                                            # hide
    ts = [t]     # プロット用の時刻データ                                   # hide
    vys = [v[2]] # プロット用の速度vyデータ                                 # hide
                                                                            # hide
    @gif while x[2] ≥ 0                                                     # hide
        # 各変数の更新                                                      # hide
        t += dt                                                             # hide
        x += v * dt                                                         # hide
        v -= k/m*v*dt + [0,g]*dt                                            # hide
                                                                            # hide
        # データの保存                                                      # hide
        push!(ts, t)                                                        # hide
        push!(vys, v[2])                                                    # hide
                                                                            # hide
        # プロット                                                          # hide
        plot(ts, vys, xlims=(0,10), ylims=(-12,0), xlabel="t", ylabel="vy") # hide
    end every 10                                                            # hide
end                                                                         # hide
main_drag()                                                                 # hide
```

```@example
using Plots                                                                # hide
function main_drag()                                                       # hide
    g = 9.81  # 重力加速度                                                 # hide
    t = 0.0   # 時刻t                                                      # hide
    dt = 0.01 # 時間ステップ                                               # hide
                                                                           # hide
    m = 0.15 # 質量                                                        # hide
    k = 0.04 # 空気抵抗パラメータ                                          # hide
                                                                           # hide
    v = [31.3, 31.3] # 速度                                                # hide
    x = [0.0, 0.0]   # 座標                                                # hide
                                                                           # hide
    xs = [x[1]] # プロット用の座標xデータ                                  # hide
    ys = [x[2]] # プロット用の座標yデータ                                  # hide
                                                                           # hide
    @gif while x[2] ≥ 0                                                    # hide
        # 各変数の更新                                                     # hide
        t += dt                                                            # hide
        x += v * dt                                                        # hide
        v -= k/m*v*dt + [0,g]*dt                                           # hide
                                                                           # hide
        # データの保存                                                     # hide
        push!(xs, x[1])                                                    # hide
        push!(ys, x[2])                                                    # hide
                                                                           # hide
        # プロット                                                         # hide
        plot(xs, ys, xlims=(0,300), ylims=(0,100), xlabel="x", ylabel="y") # hide
    end every 10                                                           # hide
end                                                                        # hide
main_drag()                                                                # hide
```

---

**4. 風の考慮**

* 風があるとき，空気抵抗は風に対するボールの相対速度を用いて``F_\mathrm{d}=k(v-v_\mathrm{wind})``で計算します。そのときのオイラー法の式を導き，プログラムを書きなさい。
* ``m=0.15~\textrm{kg}``，``k=0.04~\textrm{kg/s}``として，``x=0, y=0``の位置から``v=[31.3,31.3]~\textrm{m/s}``の初速度でボールを投げたとき，追い風``v_\mathrm{wind}=[60,0]~\textrm{m/s}``では，``x=200~\textrm{m}``の位置を通り越すことを確認しなさい。

```@example
using Plots                                                                # hide
function main_wind()                                                       # hide
    g = 9.81  # 重力加速度                                                 # hide
    t = 0.0   # 時刻t                                                      # hide
    dt = 0.01 # 時間ステップ                                               # hide
                                                                           # hide
    m = 0.15 # 質量                                                        # hide
    k = 0.04 # 空気抵抗パラメータ                                          # hide
                                                                           # hide
    v = [31.3, 31.3]     # 速度                                            # hide
    x = [0.0, 0.0]       # 座標                                            # hide
    v_wind = [60.0, 0.0] # 風速                                            # hide
                                                                           # hide
    xs = [x[1]] # プロット用の座標xデータ                                  # hide
    ys = [x[2]] # プロット用の座標yデータ                                  # hide
                                                                           # hide
    @gif while x[2] ≥ 0                                                    # hide
        # 各変数の更新                                                     # hide
        t += dt                                                            # hide
        x += v * dt                                                        # hide
        v -= k/m*(v-v_wind)*dt + [0,g]*dt                                  # hide
                                                                           # hide
        # データの保存                                                     # hide
        push!(xs, x[1])                                                    # hide
        push!(ys, x[2])                                                    # hide
                                                                           # hide
        # プロット                                                         # hide
        plot(xs, ys, xlims=(0,300), ylims=(0,100), xlabel="x", ylabel="y") # hide
    end every 10                                                           # hide
end                                                                        # hide
main_wind()                                                                # hide
```
