#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 25mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#let seriffont_cjk = "Harano Aji Mincho"
#let sansfont_cjk = "Harano Aji Gothic"
#show: js.with(
  lang: "ja",
  seriffont-cjk: seriffont_cjk,
  sansfont-cjk: sansfont_cjk
)
#let title = "8. 電力増幅回路"
#let author = "佐藤 匠"
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [作成者：#author\ 提出日：#datetime.today().display("[year]年[month]月[day]日")])
#v(2em)

== 課題1：A級とB級

A級ではトランジスタを1周期全体で導通させるため、波形のゼロクロス付近が滑らかである一方、無信号時にも電流が流れ、効率が低い。B級プッシュプルではNPNが正半周期、PNPが負半周期を担当するため効率が高いが、ベース-エミッタ電圧降下によりゼロクロス付近にクロスオーバひずみが生じる。

#figure(image("sourcefig/class_a_reference.png", width: 100%), caption: [LTspiceで構成した変成器出力A級電力増幅回路])

#figure(image("sourcefig/ltspice_class_b_circuit.png", width: 100%), caption: [LTspiceで構成したB級相補型プッシュプル電力増幅回路])

#pagebreak()
#table(columns: 4, [方式], [導通角], [特徴], [波形], [A級], [360°], [低ひずみ・低効率], [全周期], [B級], [180°ずつ], [高効率・クロスオーバひずみ], [半周期ずつ])
#figure(image("sourcefig/ltspice_class_a.png", width: 100%), caption: [A級増幅回路のLTspice波形ビューア表示])
#figure(image("sourcefig/ltspice_class_b.png", width: 100%), caption: [B級プッシュプル回路のLTspice波形ビューア表示])

== 課題2：D級

#figure(image("sourcefig/ltspice_class_d_circuit.png", width: 100%), caption: [LTspiceで構成したD級PWM出力段とLC復調回路])

D級は入力信号と三角波を比較してPWMを作り、スイッチング素子をオン・オフ動作させる。出力LCローパスフィルタでPWMの平均値を取り出し、スピーカやモータを駆動する。スイッチング中を除くと素子の電圧または電流が小さいため高効率で、携帯機器、音響アンプ、モータドライバ、電源コンバータに用いられる。実用上はデッドタイム、EMI、スイッチング損失、フィルタ設計が重要である。
