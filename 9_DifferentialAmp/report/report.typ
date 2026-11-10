#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 22mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "9. 差動増幅回路"
#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

== 目的と回路構成

差動対が入力電圧差を出力差へ変換し、同相成分を抑える動作を、LTspiceのトランジェント、DC sweep、AC解析で調べた。配布資料の図4に合わせ、2N2222を用い、各コレクタに10 kΩ、共通エミッタに9.1 kΩを接続して、電源を±15 Vとした。入力は10 mV振幅、1 kHzの正弦波である。

#figure(image("sourcefig/ltspice_differential_pair_schematic.png", width: 100%), caption: [LTspiceで作成した差動増幅回路図。トランジェント、DC sweep、AC解析の基準回路として使用。])

LTspiceのネイティブ回路図 `differential_pair.asc` から過渡解析を行った。DC sweep、AC解析、差動入力、同相入力は、回路ごとに分けた `differential_dc.asc`、`differential_ac.asc`、`differential_tran.asc`、`common_mode_tran.asc` で実行した。すべて同じ素子モデルと基本回路構成を用いている。

== DC sweepの結果

入力V1を−0.6 Vから+0.6 Vまで1 mV刻みで掃引すると、V1が小さい領域では両トランジスタがほぼ均等に電流を分け、入力差が増すにつれて電流が片側へ移る。片側のベース電圧が十分高くなると、そのトランジスタがテール電流の大半を受け持ち、反対側は遮断に近づく。したがって、コレクタ電圧は互いに逆向きに変化する。

#figure(image("sourcefig/ltspice_differential_dc.png", width: 100%), caption: [LTspice DC sweep画面の印刷出力。横軸はV1、縦軸は両コレクタ出力電圧。])

V1=0 V付近の対称バイアスでは、各コレクタ電流はおよそ0.79 mA、各コレクタ電圧は約7.1 Vとなった。テール電流の概算は $(15-0.7)/9.1=1.57$ mA (抵抗値の単位はkΩ) であり、LTspiceの動作点と整合する。

== 差動入力と同相入力

差動入力ではV1だけに正弦波を与えてV2を0 Vに固定した。Vout1は反転方向、Vout2は同相方向に動き、その差Vout1−Vout2が大きくなる。過渡波形から、差分出力の振幅は約2.8 V、差動入力の振幅は10 mVであり、小信号利得の見積りは約280 V/V（48.9 dB）である。非線形領域に近づくため、理想小信号式だけから得る値とは数%ずれる。

#figure(image("sourcefig/ltspice_differential_tran.png", width: 100%), caption: [LTspiceの波形ウィンドウから印刷出力した過渡解析グラフ。差動入力では二つのコレクタ出力が反対方向に変化する。])

同相入力ではQ3とQ4のベースに同じ信号を与えた。二つのコレクタ出力はほぼ一致し、Vout3−Vout4は計算精度の範囲でほぼ0 Vとなった。理想的な整合素子では同相信号が差分で打ち消される。

#figure(image("sourcefig/ltspice_common_mode_tran.png", width: 100%), caption: [LTspiceの同相過渡波形。入力を等しくすると二つのコレクタ出力が重なる。])

== AC解析

LTspiceの `.ac dec 51 1k 20MEG` で周波数応答を調べた。差動入力の出力差は広い周波数範囲で同相入力の出力差より大きい。差動利得を $A_d=|V_"out1"-V_"out2"|/|V_"in1"-V_"in2"|$、同相利得を $A_c=|V_"out3"-V_"out4"|/|V_"in3"|$ とし、同相信号除去比を CMRRは20 log10(Ad/Ac) dB と定義する。今回の左右対称モデルでは同相差分が極めて小さく、数値誤差によりCMRRが非常に大きく見える。実素子の不整合や配線差を含む実回路では有限値になる。

#figure(image("sourcefig/ltspice_differential_ac.png", width: 100%), caption: [LTspice AC解析での二つのコレクタ出力の差。高域では差動利得が低下する。])

== 結論

差動対は二つの入力の差を増幅し、同じ向きに加わる同相信号を出力差で抑える。DC sweepの相補的な電流移動、過渡解析での逆相コレクタ出力、AC解析での差動・同相応答の差が、差動増幅回路の基本動作と一致した。
