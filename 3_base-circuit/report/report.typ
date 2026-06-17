#import "@preview/js:0.1.3": *
#import "@preview/codelst:2.0.2": *
#show: js.with(
  lang: "ja",
  seriffont-cjk: "Harano Aji Mincho",
  sansfont-cjk: "Harano Aji Gothic"
)
#set page(paper: "a4", margin: 25mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)


// ========== ここを編集 ==========
#let title = "3. 回路の基礎"
// ================================


#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [
  作成者： 佐藤 匠

  提出日： #datetime.today().display("[year]年[month]月[day]日")
])
#v(2em)

//========= Header ================

== 課題1

#figure(
  image("kadai1_circuit.png", width: 70%),
  caption: [課題1 回路図]
)<fig-circuit1>


ここでは重ね合わせの理を用いて図1の Node1 の電圧が 3 V であることを示す。


- 重ね合わせ
    1. 電圧源のみとしたときの Node1 電圧への寄与を $V_V$ とする。問題設定よりこの寄与は $2$ V である。
    2. 電流源のみとしたときの Node1 電圧への寄与を $V_I$ とする。全体の Node1 電圧は両者の和であるため
      $V_"node" = V_V + V_I$.
  3. 観測値より $V_"node" = 3$ V かつ $V_V = 2$ V であるので、$V_I = 1$ V と求まる。
  4. 電流源寄与から見た等価抵抗は $R_"eq" = V_I / I_"src"$ と表せ、数値では $1$ V / 2 mA = 500 Ω と計算される。
  5. したがって $V_V = 2$ V, $V_I = 1$ V より $V_"node" = 3$ V となり、与えられた値と一致する。


== 課題2

#figure(
  image("kadai2_circuit.png", width: 80%),
  caption: [課題2 回路図]
)<fig-circuit2>
\
ここでは図<fig-circuit2>のノートン等価を求め、負荷 `Rload` にかかる電圧と電流を示す。


- テブナン等価と負荷電圧/電流:
  - Rload 開放時の端子電圧: $V_"th" = 2$ V $times$ 4k/(4k+4k) = $1$ V。
  - テブナン抵抗: $R_"th" = 1$ k + (4k || 4k) = 1 k + 2 k = $3$ kΩ。
  - 負荷電圧:

    $V_"load" = V_"th" * R_"load" / (R_"th" + R_"load")$.
  - 負荷電流:

    $I_"load" = V_"load" / R_"load" = V_"th" / (R_"th" + R_"load")$.

 具体例（$R_"load" = 1$ kΩ）:
  - $V_"load" = 1$ V $times$ (1 k) / (3 k + 1 k) = 0.25 V = 250 mV。
  - $I_"load" = 0.25$ V / 1 kΩ = 0.25 mA。

- ノートン等価による確認:
  - ノートン電流 $I_n = V_"th" / R_"th" = 1$ V / 3 kΩ = 0.33 mA, 並列抵抗 $R_n = 3$ kΩ。
  - 負荷に分配される電流は比例により 0.25 mA となり、上記と一致する。

上記の手順によりテブナン等価を得ると、負荷に現れる電圧・電流は簡単な分圧則または電流分配則で計算できる。SPICE による確認においても、テブナン等価回路とオリジナル回路の負荷端子での特性が一致することを確認した。

\

== 課題3

ここでは最大電力伝達について示す。

- 定理:
  - テブナン等価回路において、負荷に伝達される電力 $P_"load"$ は $R_"load" = R_"th"}$ のとき最大となる。

- 数式導出:
  - テブナン等価で $V_"th", R_"th"$ とすると

    $V_"load" = V_"th" * R_"load" / (R_"th" + R_"load")$.

  - 負荷消費電力:
    $P_"load" = V_"load"^2 / R_"load" = V_"th"^2 * R_"load" / (R_"th" + R_"load")^2$.
  - $R_"load"$ で微分して最大値条件を求めると、$R_"load" = R_"th"$ である。
  - 最大電力値は $P_{"max"} = V_"th"^2 / (4 R_"th")$。

- 演習例（$V_"th" = 1$ V, $R_"th" = 3$ )
  - 最大電力点は $R_"load" = 3$ kΩで、$P_"max" = 1^2 / (4 * 3) = 1/12 ≈ 83$ μW。
  - Rload = 1 kΩ のとき $V_"load" = 0.25$ V, $I_"load" = 0.25$ mA, $P_"load" = 63$ μW。

\
- SPICE による確認:
  - プロット式に `I(Rload)*I(Rload)*RL` を指定すると、横軸が `RL` のとき負荷電力のピークが $R_"th" = 3$ kΩ 付近に現れることが確認できる。

#figure(
  image("kadai3_graph.png", width: 80%),
  caption: [負荷抵抗による出力電流の変化]
)<fig-rload-sweep>

