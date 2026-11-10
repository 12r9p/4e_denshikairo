#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 20mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "9. 差動増幅回路"
#let graph(path, caption) = figure(
  image(path, width: 100%),
  caption: caption,
)

#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

== 目的と回路構成

差動対が入力電圧差を出力差へ変換し、同相成分を抑える動作を、LTspiceのDC sweep、過渡解析、AC解析で確認した。配布資料の図4に合わせ、Q1～Q4に2N2222を用い、コレクタ抵抗はそれぞれ10 kΩ、共通エミッタ抵抗は9.1 kΩ、電源は±15 Vとした。過渡解析の正弦波入力は振幅10 mV、周波数1 kHzである。

#figure(image("sourcefig/ltspice_differential_pair_schematic.png", width: 94%), caption: [LTspiceで作成した差動対の回路図。各解析ファイルは入力条件を分けて保存し、同相入力ではVIN2から両ベースへ実配線している。])

解析回路を `differential_dc.asc`、`differential_ac.asc`、`differential_tran.asc`、`common_mode_tran.asc`、`common_mode_ac.asc` に分けた。いずれも素子モデルと基本的な差動対の構成は同じであり、別名ネットだけに頼らず、信号のつながりは回路図上の配線で示した。

== 課題1：DC sweep

入力V1を−0.6 Vから+0.6 Vまで1 mV刻みで掃引した。V1が0 V付近では左右対称となり、テール電流をQ1とQ2がほぼ半分ずつ受け持つ。入力差が大きくなると電流が片側へ移り、対応するコレクタ電圧は低下、反対側の電圧は上昇する。

#graph("sourcefig/ltspice_differential_dc.png", [LTspice DC sweep。コレクタ電圧VOUT1/VOUT2とコレクタ電流Ic(Q1)/Ic(Q2)を同時に表示。])

V1=0 Vではコレクタ電流は各約0.79 mA、コレクタ電圧は各約7.1 Vとなった。テール電流の概算値は $(15-0.7)/9.1=1.57$ mA (抵抗値をkΩで表記) であり、シミュレーションの動作点と整合している。左右のコレクタ電流が入れ替わる様子と、出力電圧が反対向きに変わる様子が確認できた。

=== 課題1：AC解析

`.ac dec 51 1k 20MEG` で周波数応答を調べた。VIN1にAC 1 Vを加え、VIN2を0 Vとした。VOUT1とVOUT2の利得はほぼ同じで、位相は反対となる。低中域では各出力の利得が約43 dBを保ち、高域では低下し始めた。

#graph("sourcefig/ltspice_differential_ac.png", [LTspice AC解析。VOUT1、VOUT2の利得と位相に加え、出力差VOUT1−VOUT2を表示。])

== 課題2：過渡解析

差動入力ではVIN1に10 mV、1 kHzの正弦波を加え、VIN2を0 Vに固定した。VOUT1とVOUT2は逆相で変化し、出力差VOUT1−VOUT2は約2.8 Vの振幅となった。入力差の振幅を10 mVとすると、過渡波形から見積もった差動利得は約280 V/V、約48.9 dBである。出力差は入力より大きく、差動増幅の動作を示している。

#graph("sourcefig/ltspice_differential_tran_complete.png", [LTspice差動入力の過渡解析。VIN1、各コレクタ出力、差分出力VOUT1−VOUT2。])

同相入力ではVIN2をQ3とQ4の両ベースへ配線し、同じ10 mV、1 kHzの信号を加えた。二つのコレクタ出力はほぼ重なり、VOUT3−VOUT4は0 V近傍にとどまる。整合した理想モデルでは、同じ向きの入力成分が出力差で打ち消される。

#graph("sourcefig/ltspice_common_mode_tran_complete.png", [LTspice同相入力の過渡解析。VIN2、VOUT3/VOUT4とその出力差を表示。小さな残差はプロット上ではほぼ0 Vとなる。])

== 課題3：AC差動利得と同相利得

差動入力回路では出力差を $V_"out1"-V_"out2"$、同相入力回路では $V_"out3"-V_"out4"$ としてLTspice上で計算した。差動入力の中低域では出力差利得が約49 dBで、高域になると低下する。

#graph("sourcefig/ltspice_differential_ac.png", [差動入力回路のLTspice AC結果。赤線が出力差VOUT1−VOUT2の利得で、青線と緑線が各出力の利得・位相。])

同相入力回路の理想モデルでは左右対称性により出力差はほぼ0 Vである。LTspiceのACプロットでは差分が数値計算の下限付近に見えるため、この値から実回路の同相利得やCMRRを有限値として評価することはできない。CMRRは $20 log_{10}(|A_d|/|A_c|)$ で定義されるが、今回の完全対称モデルでは同相利得が数値誤差に埋もれる。素子ばらつきなどを含む実回路では有限の値となる。

#graph("sourcefig/ltspice_common_mode_ac.png", [LTspice同相入力のAC解析。出力差VOUT3−VOUT4は数値誤差の範囲にあり、物理的な同相利得を示す曲線ではない。])

== 結論

DC sweepでは差動対のテール電流が左右へ移り、二つのコレクタ電圧が逆向きに変化した。過渡解析では差動入力から大きな出力差が得られ、同相入力では出力差がほぼ0 Vとなった。AC解析でも差動出力差は広い周波数帯域で確認でき、高域で減衰した。以上から、差動対は入力差を増幅し、同相信号を出力差として抑えることを確認した。
