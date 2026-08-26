#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 25mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#let seriffont_cjk = "Harano Aji Mincho"
#let sansfont_cjk = "Harano Aji Gothic"
#show: js.with(
  lang: "ja",
  seriffont-cjk: seriffont_cjk,
  sansfont-cjk: sansfont_cjk
)
#set heading(numbering: none)
#set figure(numbering: "1", supplement: [図])
#let title = "5. 全波整流回路"
#let author = "佐藤 匠"
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [作成者：#author\ 提出日：#datetime.today().display("[year]年[month]月[day]日")])
#v(2em)

== 課題1：半波整流

1 Hと40 mHの結合インダクタで巻数比5:1の降圧トランスを作り、二次側にダイオードと40 Ω負荷を接続した。正半周期ではダイオードが導通し、負半周期では逆阻止するため、負荷電圧と電流は半波整流波形になる。LTspiceの過渡解析結果を図に示す。

#figure(image("sourcefig/bridge_reference.png", width: 100%), caption: [全波整流回路])

#figure(image("sourcefig/ltspice_half_wave.png", width: 100%), caption: [半波整流のLTspice波形ビューア表示])

== 課題2：ブリッジ整流

ブリッジ回路では正負どちらの半周期でも2個のダイオードが導通し、負荷には同じ極性の電圧が現れる。二次側電流は基本的に電源電圧に対応した正弦状となるが、ダイオードのしきい値を超えるまで電流が流れないため、ゼロクロス付近でひずみが生じる。

#figure(image("sourcefig/ltspice_bridge_waveform.png", width: 100%), caption: [ブリッジ整流のLTspice波形ビューア表示])

== 課題3：平滑コンデンサとチョークコイル

コンデンサは整流電圧のピーク付近で充電し、入力電圧が下がる区間で負荷へ放電する。そのため出力の谷が持ち上がり、二次側電流は充電時だけ流れるパルス状になる。LTspice解析結果を図に示す。Lを直列に追加すると電流変化が抑えられ、LCフィルタとしてリップルが減少する。

#figure(image("sourcefig/ltspice_capacitor.png", width: 100%), caption: [平滑コンデンサのLTspice波形ビューア表示])

== 課題4：50 VDC・5 A電源の設計

負荷抵抗は $R_L=50/5=10$ Ωとした。全波整流のリップル周波数は100 Hzであり、コンデンサ入力型の概算式

$ Delta V approx I/(f_r C) $

から、$C >= 5/(100 times 5)=10$ mFが必要である。余裕を見て$C=22$ mFとした。二次側ピークを約58 Vとするため、一次100 Vrmsに対し二次約41 Vrms、巻数比約2.43:1とした。L=10 μHを直列に置き、LCフィルタで電流と電圧の脈動を抑えた。LTspice解析では出力約52.3 V、負荷電流約5.23 A、出力リップル約1 Vとなり、目標の50 VDC・5 A・脈動5 V以下を満たす設計となった。実際の出力直流値、リップル振幅、素子電流は `04_design_50V_5A.cir` の過渡解析で確認した。

#figure(image("sourcefig/ltspice_design.png", width: 100%), caption: [50 V・5 A電源設計のLTspice波形ビューア表示])
