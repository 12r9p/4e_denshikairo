#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 22mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "11. CMOS論理回路"
#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

== 目的とMOSモデル

CMOSインバータを基本単位として、教材課題のNOR回路とXOR回路を設計し、LTspiceで入力組合せと出力を確認した。教育用の簡易Level-1モデルを使用し、NMOSは $V_T=0.7$ V、$K_P=120 μ A/V^2$、PMOSは $V_T=-0.7$ V、$K_P=50 μ A/V^2$ とした。電源は5 Vである。これはプロセス固有のデバイスモデルではない。

#figure(image("sourcefig/circuits.svg", width: 100%), caption: [LTspice回路図を再現したNORおよびXORの接続図。NORのネイティブ回路図は `nor.asc`、NOR/XORの一括解析入力は `nor_xor.cir`。])

== 課題1：CMOS NOR

NORではPMOSを直列にして、A=B=0のときにだけ出力を電源へ接続する。NMOSは並列にし、AまたはBが1なら出力をGNDへ引き下げる。論理式は $Y=¬(A+B)$ となる。

== 課題2：CMOS XOR

XORは4個のCMOS NAND2を接続して構成した。$N_1=¬(A B)$、$N_2=¬(A N_1)$、$N_3=¬(B N_1)$、$Y=¬(N_2 N_3)$ とすれば $Y=A⊕ B$ になる。各NAND2はPMOS並列2本とNMOS直列2本で構成したため、全体では16 MOSFETである。

#table(columns: 4, [A], [B], [NOR], [XOR], [0], [0], [1], [0], [0], [1], [0], [1], [1], [0], [0], [1], [1], [1], [0], [0])

== LTspice結果

LTspiceで0〜40 µsの過渡解析を行い、入力AとBの周期をそれぞれ40 µsと20 µsに設定した。これにより00、01、11、10の各組合せを順番に確認できる。NORは00のときだけHigh、XORは入力が異なる01と10のときだけHighとなり、真理値表と一致した。出力の遷移時間と微小なオーバーシュートは、MOSモデルと負荷容量を理想化した設定に依存する。

#figure(image("sourcefig/truth.svg", width: 100%), caption: [LTspice過渡解析。V(yn)はNOR出力、V(y)はXOR出力。])

== 結論

NORの直列PMOS・並列NMOSと、NANDゲート4段によるXORの構成を確認した。LTspice出力は4通りの入力組合せで期待する論理値を示した。より実デバイスに近い遅延や消費電力を得るには、製造プロセスに対応したMOSFETモデルと負荷条件が必要である。
