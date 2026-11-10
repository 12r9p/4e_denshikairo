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
#let title = "7. JFETとMOSFETの静特性・電圧分割バイアス"
#let author = "佐藤 匠"
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [作成者：#author\ 提出日：#datetime.today().display("[year]年[month]月[day]日")])
#v(2em)

== 課題1：微分値

$d(I_D)/d(V_"GS")$ は、ゲート電圧を微小に変化させたときのドレイン電流の変化率であり、トランスコンダクタンス $g_m$ を表す。値が大きいほど、同じ入力電圧変化で大きなドレイン電流変化が得られる。

#figure(image("sourcefig/ltspice_mos_circuit.png", width: 65%), caption: [LTspiceで構成したMOSFETの静特性測定回路])

#figure(image("sourcefig/ltspice_jfet.png", width: 100%), caption: [JFETのLTspice波形ビューア表示])

== 課題2：N-MOSFETの出力特性

低い$V_"GS"$ではチャネルが形成されず電流は小さい。$V_"GS"$がしきい値を超えると電流が増加し、$V_"DS"$が十分大きい領域では飽和する。LTspiceの二重掃引結果を図に示す。BJTがベース電流で制御されるのに対し、MOSFETはほぼゲート電流を必要とせず、$V_"GS"$で制御される。

#figure(image("sourcefig/ltspice_mos_output.png", width: 100%), caption: [N-MOSFETの$V_"DS"$-$I_"D"$特性])

== 課題3：オン抵抗

10 Vゲート駆動時に $R_"DS"("on")=V_"DS"/I_D$ をプロットし、RSJ400N10のデータシート最大値0.25 Ωと比較する。LTspiceの曲線を図に示す。温度、電流、測定点の違いにより、シミュレーション値と最大規格値は一致しない。

#figure(image("sourcefig/ltspice_ron.png", width: 100%), caption: [RSJ400N10のオン抵抗のLTspice表示])

== 課題4：P-MOSFET

Pチャネルでは電圧・電流の極性がNチャネルと反転し、ソースを高電位、ゲートをソースより低電位にすると導通する。一般にNチャネルは同じ耐圧・電流定格でオン抵抗が小さく、電子の移動度が高いため多用される。

#figure(image("sourcefig/ltspice_pmos.png", width: 100%), caption: [P-MOSFETのIV特性のLTspice表示])

== 課題5：電圧分割バイアス

ゲート電流がほぼゼロなので、$V_G=R_2V_"CC"/(R_1+R_2)$で静止点を設定できる。ソース抵抗による負帰還は動作点を安定化する。電圧分割バイアス回路では、入力とドレイン出力の位相、直流動作点、増幅率を確認する。LTspiceの入力・ゲート・ドレイン波形を図に示す。

#figure(image("sourcefig/ltspice_bias.png", width: 100%), caption: [電圧分割バイアス回路のLTspice波形表示])
