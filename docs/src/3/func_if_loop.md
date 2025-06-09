# 関数・条件分岐・ループの基礎

## Juliaの関数

### 関数の作り方

* `function`を使えば自由に関数を定義することができます。
* `one_plus_two`のように関数の名前は自由です。
    * ただし，数字から始められない等の制約はあります。
* `function`は必ず`end`で終わるように書きます。

```@repl
function one_plus_two()
    1 + 2
end
one_plus_two()
```

### 引数を定義してみよう

* 引数は関数の入力変数のこと

```@repl
function add(x, y) # x, y の2つが引数
    x + y
end
add(2, 3)
add([1,2], [3,4])
```

### `function`を使わなくても書ける

* 短い関数には便利
* `=`の左に関数名と引数，右側に内容を書く

```@repl
f(x) = 2x^2 - 3x + 2
f(2)
```

### 自分で作った関数も他の関数と同じように使える

```@example
using Plots
θ = range(0, 20π, step=0.1)
x(θ) = θ * cos(θ) # 関数xを定義
y(θ) = θ * sin(θ) # 関数yを定義
plot(x.(θ), y.(θ); aspect_ratio = :equal) # x,yをブロードキャストで実行
```

### 関数の返り値の制御

```@example
function g(x)
    return 3     # 直ちに値を返し，それ以降は実行されない
    x^2 + 2x - 1 # ここは実行されない
end
```

!!! tip
    Juliaでは関数命名の慣習として，引数の中身を変えるような操作には`!`をつけます。例題の`push!(list, x)`も`list`の末尾に`x`を挿入する（`x`の中身が変わる）操作なので`!`がついています。
    ```@repl
    x = [1,2,3]
    push!(x, 10) # xの末尾に値を挿入する。
    x # x自身の値が変わっていることに注意。
    ```

## 値の比較

値の比較では，正しければ`true`，誤りであれば`false`が返ってきます。

* `a == b`：`a`が`b`と等しい
* `a != b`：`a`が`b`と等しくない
* `a > b`：`a`が`b`より大きい
* `a < b`：`a`が`b`より小さい
* `a >= b`：`a`が`b`以上
* `a <= b`：`a`が`b`以下

```@repl
1 == 1
1 == 2
1 != 2
1 == 1.0
1 < 2
1.0 > 3
1 >= 1.0
-1 <= 1
3 < -0.5
1 < 2 <= 2.0 < 3 == 3.0 != 4 # 繋ぎ合わせることもできる
```

!!! tip
    比較には以下のUnicodeも使える
    * `≠`：`!=`と同じ（`\neq[Tab]`）
    * `≥`：`>=`と同じ（`\ge[Tab]`）
    * `≤`：`<=`と同じ（`\le[Tab]`）

!!! tip
    `&&`と`||`を使えばより細かく制御できる
    ```@repl
    x = 1; y = 2;
    x < 2 && y < 2
    x < 2 || y < 2
    ```

## 条件分岐

`if`文を使うと条件分岐ができます。
`if`，`elseif`，`else`の3つを使って制御できます。

* `if`は「もし〜なら」
* `elseif`は「それがダメで，もし〜なら」
* `else`は「それ以外全部」

```@example
function compare_values(a, b)
    if a > b
        println("aはbより大きい")
    elseif a < b # 2
        println("aはbより小さい")
    else
        println("aとbは等しい")
    end
end

compare_values(2, 3)
```

わかった人は，数を受け取り，正の値の時は`"正の値です"`，負の値のときは"`"負の値です"`，0の時は，`"0です"`と出力する関数を作ってみてください。

## Juliaの反復計算

### `while`ループ

```@example
function f()
    i = 1
    while i < 5 # i < 5 がtrueであればループを続ける
        @show(i)
        i += 1
    end
end

f()
```

### `for`ループ

```@repl
for i in [1, 4, 0] # 一つずつ取り出してiに代入される
    @show i
end
for i in 1:5
    @show i
end
for i in 1:0.2:3
    @show i
end
for i in [1 2; 3 4] # 出力の順番に注意
    @show i
end
```

### ループの中断

#### `break`

即座にループを中断します。`break`以降は実行されません。

```@repl
for i in 1:5
    i > 3 && break # ここでの&&は左がtrueだったら右が実行される
    @show i
end
```

#### `continue`

`continue`は，それ以降のループの中の内容をスキップして，次のループに進みます（ループは継続されます）。

```@repl
for i in 1:5
    i == 3 && continue
    @show i
end
```

!!! tip "アニメーションの作成"
    `for`ループの前に`@gif`をつけ，`plot`関数を書いてプログラムを実行すると，アニメーションを簡単に作成できます。

    ```@example
    using Plots # hide
    t = range(0, 2π, length = 100)
    x = @. 16sin(t)^3
    y = @. 13cos(t) - 5cos(2t) - 2cos(3t) - cos(4t)
    @gif for i in 1:length(t)
        plot(x[1:i], y[1:i], xlims=(-20,20), ylims=(-20,20), aspect_ratio=1)
    end
    ```

    `every`を使うと保存する頻度をを調節できます。

    ```@example
    using Plots # hide
    t = range(0, 2π, length = 100)
    x = @. 16sin(t)^3
    y = @. 13cos(t) - 5cos(2t) - 2cos(3t) - cos(4t)
    @gif for i in 1:length(t)
        plot(x[1:i], y[1:i], xlims=(-20,20), ylims=(-20,20), aspect_ratio=1)
    end every 5
    ```

## 練習

以下の練習問題では，上で学んだことを使って解いてみましょう。

**1. `rand(100)`の配列の合計を返す関数`sum_numbers(data)`を作りなさい。**

**2. `[-2, 0, 3, -1, 5, 0]`のような数の配列に対して，"正の数の個数"，"負の数の個数"，"0の個数"を数える関数`count_signs(data)`を作りなさい。**

**3. `rand(100)`から最大値を見つける関数`find_max(data)`を書きなさい。**

**4. 3.で作成した関数を修正して，`rand(100)`の中で最大値が何番目か（インデックス）を返す関数`find_max_index(data)`を作りなさい。**

**5. `rand(100)`の中で「`0.3`より大きく`0.7`未満」の値の個数を数える関数`count_in_range(data)`を作りなさい。**

**6. `rand(100)`の中で最初に`0.98`より大きい値を見つけて返す`first_over(data, threshold)`を作りなさい。`0.98`は引数`threshold`として受け取る形にしています。**

**7. 中心`(2,3)`，半径`2`の円を描くアニメーションを作成しなさい。**
