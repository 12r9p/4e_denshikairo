#set page(paper: "a4", margin: 25mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#let title = "8. 電力増幅回路"
#let author = "佐藤 匠"
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [作成者：#author\ 提出日：#datetime.today().display("[year]年[month]月[day]日")])
#v(2em)

== 課題1：A級とB級

A級ではトランジスタを1周期全体で導通させるため、波形のゼロクロス付近が滑らかである一方、無信号時にも電流が流れ、効率が低い。B級プッシュプルではNPNが正半周期、PNPが負半周期を担当するため効率が高いが、ベース-エミッタ電圧降下によりゼロクロス付近にクロスオーバひずみが生じる。

#table(columns: 4, [方式], [導通角], [特徴], [波形])
#box(width: 100%, inset: 1em, stroke: gray, [ここにA級/B級の回路図とSPICE波形を配置])

== 課題2：D級

D級は入力信号と三角波を比較してPWMを作り、スイッチング素子をオン・オフ動作させる。出力LCローパスフィルタでPWMの平均値を取り出し、スピーカやモータを駆動する。スイッチング中を除くと素子の電圧または電流が小さいため高効率で、携帯機器、音響アンプ、モータドライバ、電源コンバータに用いられる。実用上はデッドタイム、EMI、スイッチング損失、フィルタ設計が重要である。
