# 演習：ホール・イン・ワン シミュレータ

ここでは，与えられた(1) ホールの位置，(2) 風の強さから，ホールインワン（その中でも直接ホールに入るダンクショット）をするためのボールの初速度を自動で計算できるプログラムを作ります。

---

**1. [演習：ボールの自由落下シミュレーション](@ref)で作成したプログラムを編集して，関数の引数をボールの初速度$v_0$と角度$\theta$にしなさい。**
* ヒント：`v = v0 * [cos(deg2rad(θ)), sin(deg2rad(θ))]`

---

**2. 1で作成したプログラムと[二分法](@ref)のプログラムを用いて，ホールインワンするためのボールの初速度$v_0$を計算するプログラムを書きなさい。**
* 計算条件は，$m=0.15~\textrm{kg}$，$k=0.04~\textrm{kg/s}$，向い風$10~\textrm{m/s}$，角度は$45^\circ$，ホールは$x=50~\textrm{m}$の位置にあるとする。

```@setup exercise
using Plots

function bisection(f, a, b)

    if f(a) * f(b) > 0
        error("f(a)とf(b)が同符号です")
    end

    n = 0
    while true

        # ステップ2
        n += 1
        c = (a + b) / 2
        fc = f(c)

        if abs(a-b) < 1e-8
            println("計算回数は", n, "です")
            return c # 解が見つかったら直ちに値を返す
        end

        # ステップ3
        if f(a) * fc < 0
            b = c
        else
            a = c
        end

    end
end

function main_wind_2(v0, θ)
    g = 9.81
    t = 0.0
    dt = 0.01
    m = 0.15
    k = 0.04
    v = v0 * [cos(deg2rad(θ)), sin(deg2rad(θ))]
    x = [0.0, 0.0]
    v_wind = [-10.0, 0.0];
    xs = [x[1]]
    ys = [x[2]]
    while x[2] ≥ 0
        t += dt
        x += v * dt
        v -= k/m*(v-v_wind)*dt + [0,g]*dt
        push!(xs, x[1])
        push!(ys, x[2])
    end
    xs, ys
end

function find_required_velocity_2(θ)
    g(v) = main_wind_2(v, θ)[1][end] - 50
    v0 = bisection(g, 10, 100)
    xs, ys = main_wind_2(v0, θ)

    @gif for i in eachindex(xs, ys)
        plot(xs[1:i], ys[1:i], xlims = (0,60), ylims = (0,40))
    end every 5
end
```

```@example exercise
find_required_velocity_2(45) # hide
```

---

**3. 2で作成したプログラムを修正して，ホールが$x$方向に$-10~\textrm{m/s}$で動いている場合にホールインワンするためのボールの初速度$v_0$を計算するプログラムを書きなさい。**

```@setup exercise
function main_wind_3(v0, θ)
    g = 9.81
    t = 0.0
    dt = 0.01
    m = 0.15
    k = 0.04
    x = [0.0, 0.0]
    v = v0 * [cos(deg2rad(θ)), sin(deg2rad(θ))]
    x_hole = [50.0, 0.0]
    v_hole = [-10.0, 0.0]
    v_wind = [-10.0, 0.0]
    xs = [x[1]]
    ys = [x[2]]
    xs_hole = [x_hole[1]]
    ys_hole = [x_hole[2]]
    while x[2] ≥ 0.0
        t += dt
        x += v * dt
        x_hole += v_hole * dt
        v -= k/m*(v-v_wind)*dt + [0,g]*dt
        push!(xs, x[1])
        push!(ys, x[2])
        push!(xs_hole, x_hole[1])
        push!(ys_hole, x_hole[2])
    end
    xs, ys, xs_hole, ys_hole
end

function find_required_velocity_3(θ)
    function g(v)
        xs, ys, xs_hole, ys_hole = main_wind_3(v, θ)
        xs[end] - xs_hole[end]
    end
    v0 = bisection(g, 10, 100)
    xs, ys, xs_hole, ys_hole = main_wind_3(v0, θ)

    @gif for i in eachindex(xs, ys)
        plot(xs[1:i], ys[1:i], xlims = (0,60), ylims = (0,40))
        scatter!([xs_hole[i]], [ys_hole[i]])
    end every 5
end
```

```@example exercise
find_required_velocity_3(45) # hide
```

---

**4. 3で作成したプログラムを修正して，ホールが$x$方向に$-5~\textrm{m/s}$，$y$方向（鉛直上向き）に$1~\textrm{m/s}$で動いている場合にホールインワンするためのボールの初速度$v_0$を計算するプログラムを書きなさい。**


```@setup exercise
function main_wind_4(v0, θ)
    g = 9.81
    t = 0.0
    dt = 0.01
    m = 0.15
    k = 0.04
    x = [0.0, 0.0]
    v = v0 * [cos(deg2rad(θ)), sin(deg2rad(θ))]
    x_hole = [50.0, 0.0]
    v_hole = [-5.0, 1.0]
    v_wind = [-10.0, 0.0]
    xs = [x[1]]
    ys = [x[2]]
    xs_hole = [x_hole[1]]
    ys_hole = [x_hole[2]]
    while x[2] ≥ x_hole[2]
        t += dt
        x += v * dt
        x_hole += v_hole * dt
        v -= k/m*(v-v_wind)*dt + [0,g]*dt
        push!(xs, x[1])
        push!(ys, x[2])
        push!(xs_hole, x_hole[1])
        push!(ys_hole, x_hole[2])
    end
    xs, ys, xs_hole, ys_hole
end

function find_required_velocity_4(θ)
    function g(v)
        xs, ys, xs_hole, ys_hole = main_wind_4(v, θ)
        xs[end] - xs_hole[end]
    end
    v0 = bisection(g, 10, 100)
    xs, ys, xs_hole, ys_hole = main_wind_4(v0, θ)

    @gif for i in eachindex(xs, ys)
        plot(xs[1:i], ys[1:i], xlims = (0,60), ylims = (0,40))
        scatter!([xs_hole[i]], [ys_hole[i]])
    end every 5
end
```

```@example exercise
find_required_velocity_4(45) # hide
```
