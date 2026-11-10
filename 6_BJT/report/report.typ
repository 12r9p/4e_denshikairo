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
#let title = "6. BJTの静特性とエミッタ接地増幅回路"
#let author = "佐藤 匠"
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [作成者：#author\ 提出日：#datetime.today().display("[year]年[month]月[day]日")])
#v(2em)

== 課題I：静特性

2SC1815GRのモデルを用いて、入力特性 $V_"BE"-I_B$、電流増幅率 $h_"FE"=I_C/I_B$、出力特性 $V_"CE"-I_C$ を求めた。代表として入力特性のLTspice解析結果を図に示す。

#figure(image("sourcefig/ltspice_bjt_input_circuit.png", width: 100%), caption: [LTspiceで構成した2SC1815GRの入力特性測定回路])

#figure(image("sourcefig/ltspice_input_characteristic.png", width: 100%), caption: [2SC1815GRのLTspice波形ビューア表示])

入力特性はベース-エミッタ接合のダイオード特性に近く、$V_"BE"$の増加に対して$I_B$が急増する。$h_"FE"$は動作点とコレクタ電流に依存し、モデルの公称値はおよそ283である。出力特性では、$V_"CE"$が十分大きい領域で$I_C$がほぼ一定となる。

== 課題II：エミッタ接地増幅回路

直流バイアス $V_"DC"=0.65$ V、入力周波数 $f=1$ kHz とした。コレクタ抵抗を $R_C=4$ kΩ、電源を $V_"CC"=20$ Vとし、入力振幅を5, 10, 15, 20 mVに変化させた。各条件をLTspiceの`.step`解析で同時に計算した。

#table(columns: 5, [入力[mV]], [出力振幅[V]], [増幅率], [直流値[V]], [波形], [5], [0.707], [141], [16.16], [クリップなし], [10], [1.435], [144], [15.97], [クリップなし], [15], [2.204], [147], [15.65], [クリップなし], [20], [3.039], [152], [15.18], [軽微な非線形])
#figure(image("sourcefig/ltspice_common_emitter_sweep.png", width: 100%), caption: [4条件を重ねたエミッタ接地回路のLTspice波形ビューア表示])

小信号等価回路では、入力側を $h_"ie"$、電流源を $h_"fe" i_b$、出力側を $R_C$ と表す。したがって中域での電圧増幅率は $A_v approx -h_"fe" R_C / h_"ie"$ となる。本モデルでは入力特性から $h_"ie"$ を読み取り、解析値とLTspiceの振幅比を比較する。LTspiceでは上表のように入力振幅の増加に伴い増幅率がわずかに変化し、これはトランジスタの非線形性による。

エミッタ接地回路では、$I_C$の増加により$R_C$の電圧降下が増えるため、コレクタ出力は入力と逆位相になる。小信号近似では、$A_v$は$h_"FE"$、$h_"ie"$、$R_C$から見積もり、SPICE値と比較する。

== 直流動作点の調整

出力の直流値が $V_"CC"/2$ 程度になるように$V_"CC"$またはコレクタ側抵抗を調整し、出力振幅が最大になる条件を確認する。計算値とSPICE値の差は、非線形性、モデルの内部抵抗、信号振幅による動作点移動で説明する。
