#import "@preview/js:0.1.3": *
#import "@preview/codelst:2.0.2": *
#show: js.with(
  lang: "ja",
  seriffont-cjk: "Harano Aji Mincho",
  sansfont-cjk: "Harano Aji Gothic"
)
#set page(paper: "a4", numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#set figure(numbering: "1", supplement: [図])
//図とキャプションの間のスペースを調整
#set figure(gap: -1em)

// ========== ここを編集 ==========
#let title = "2. RLC 共振回路のステップ変化とフィルタリング特性"
// ================================


#let author = "佐藤 匠"
#set page(paper: "a4", margin: 25mm)
#set text(lang: "ja")
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [
  作成者： #author
  
  提出日： #datetime.today().display("[year]年[month]月[day]日")
])
#v(10em)

//========= Header ================

== 課題 2-1

課題 2-1 では、直列 RLC 回路の共振特性を AC 解析で確認した。

回路図は図 @fig-circuit-211, @fig-circuit-212 に示す。

結果を図 @fig-r-sweep と図 @fig-l-sweep に示す。


#figure(
  image("ig-circuit-211.png", width: 80%),
  caption: [課題 2-1 回路図1]
)<fig-circuit-211>
#figure(
  image("ig-circuit-212.png", width: 80%),
  caption: [課題 2-1 回路図2]
)<fig-circuit-212>

#figure(
  image("R_sweep.png", width: 80%),
  caption: [共振電流曲線 , R を Sweep させたときの共振特性]
) <fig-r-sweep>

#figure(
  image("L_sweep.png", width: 80%),
  caption: [共振電流曲線 , L を Sweep させたときの共振特性]
) <fig-l-sweep>

\

図 @fig-r-sweep は、抵抗 $R$ を変化させたときの電流共振特性である。直列 RLC 回路では共振角周波数

$ omega_0 = 1 / sqrt(L C) $

したがって共振周波数は

$ f_0 = omega_0 / (2 pi) = 1 / (2 pi sqrt(L C)) $

で与えられる。品質係数は

$ Q = (1 / R) sqrt(L / C) $

で表される。$R$ が大きいと $Q$ は小さくなりピークは低く広がる。逆に $R$ が小さいとピークは高く鋭くなる。

#v(1em)

素子値: L = 20 mH, C = 2 μF

- 共振周波数:

  $ f_0 = 1 / (2 pi sqrt((20 × 10^-3)(2 × 10^-6))) $

  よって、共振周波数は約 796 Hz である。

- 抵抗を 10 Ω と 100 kΩ の 2 値で比較:

  - R = 10 Ω のとき、
  $ Q = (1 / 10) sqrt((20 × 10^-3) / (2 × 10^-6)) = 10 $
  - R = 100 kΩ のとき、
  $ Q = (1 / 10^5) sqrt((20 × 10^-3) / (2 × 10^-6)) = 0.001 $

これより、図 @fig-r-sweep に示されるように低抵抗では鋭いピーク（高 Q）、高抵抗ではほとんど共振ピークが見えない（低 Q）ことが説明できる。

\

図 @fig-l-sweep は、インダクタンス $L$ を変化させた結果である。式 $f_0 = 1 / (2 pi sqrt(L C))$ より、$L$ を大きくすると共振周波数は低下し、$L$ を小さくすると共振周波数は上昇する。



- 代表的な L の値として L = 20 mH と L = 10 mH を比較し、C = 2 μF を仮定すると

  $ f_0 = 1 / (2 pi sqrt((20 × 10^-3)(2 × 10^-6))) $

  これは約 796 Hz である。

  $ f_0 = 1 / (2 pi sqrt((10 × 10^-3)(2 × 10^-6))) $

  これは約 1126 Hz である。

（計算は $f_0 = 1 / (2 pi sqrt(L C))$ を用いる）。図 @fig-l-sweep の山が左右に移動する挙動はこれと整合する。

#pagebreak()

== 課題 2-2

課題 2-2 では、RLC の配置を変えた 2 種類のフィルタ特性を AC 解析で確認した。

回路図は図 @fig-circuit-221 , @fig-circuit-222 に示す。

図 @fig-filter1 と図 @fig-filter2 に、その回路と周波数特性を示す。

#figure(
  image("ig-circuit-221.png", width: 80%),
  caption: [課題 2-2 回路図 フィルター1]
)<fig-circuit-221>
#figure(
  image("ig-circuit-222.png", width: 80%),
  caption: [課題 2-2 回路図 フィルター2]
)<fig-circuit-222>

#figure(
  image("filter1.png", width: 80%),
  caption: [フィルタ1特性 ]
) <fig-filter1>

#figure(
  image("filter2.png", width: 80%),
  caption: [フィルタ2特性 ]
) <fig-filter2>
\
図 @fig-filter1 は、R を直列に入れ、出力側に $L$ と $C$ を並列接続した回路である。$L$ と $C$ の並列共振では、共振周波数付近で見かけのインピーダンスが高くなるため、共振近傍だけが通る帯域通過特性になる。低周波側では $L$ が低インピーダンスになって出力が下がり、高周波側では $C$ が低インピーダンスになって出力が下がる。

図 @fig-filter2 は、R を直列に入れ、出力側に $L$ と $C$ を直列接続した回路である。$L$ と $C$ の直列共振では、共振周波数付近で見かけのインピーダンスが低くなるため、共振近傍だけが強く抑えられる帯域阻止特性になる。

数値例（図 @fig-filter1 / @fig-filter2 より）:

- 図 @fig-filter1: R = 470 Ω, L = 4.7 mH, C = 0.01 μF
- 図 @fig-filter2: R = 470 Ω, L = 4.7 mH, C = 0.1 μF

中心周波数はどちらも

$ f_0 = 1 / (2 pi sqrt(L C)) $

で与えられる。よって、

- 図 @fig-filter1 の中心周波数は約 23.2 kHz
- 図 @fig-filter2 の中心周波数は約 7.35 kHz

したがって、コンデンサ値を 10 倍にすると中心周波数は $1 / sqrt(10)$ 倍に下がる。図 @fig-filter1 と図 @fig-filter2 の違いは、この共振条件と接続方法の違いで説明できる。

