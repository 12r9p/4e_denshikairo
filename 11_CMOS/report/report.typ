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

== 回路図

入力AとBは電圧源から各MOSFETのゲートまで回路図上に配線を引き、ラベルを離れた場所で一致させる接続方法は使っていない。

#figure(image("sourcefig/ltspice_nor_schematic.png", width: 100%), caption: [LTspiceで作成したCMOS NOR回路図。直列PMOSと並列NMOSを個別のMOSFETで構成し、入力A・Bをゲートまで直接配線した。])
#figure(image("sourcefig/ltspice_xor_schematic.png", width: 100%), caption: [LTspiceで作成したCMOS XOR回路図。NAND2サブ回路4段を接続し、入力A・Bから各ゲートまでを回路図上の配線で示した。])

== 課題1：CMOS NOR

NORではPMOSを直列にして、A=B=0のときにだけ出力を電源へ接続する。NMOSは並列にし、AまたはBが1なら出力をGNDへ引き下げる。論理式は $Y=¬(A+B)$ となる。

== 課題2：CMOS XOR

XORは4個のCMOS NAND2を接続して構成した。$N_1=¬(A B)$、$N_2=¬(A N_1)$、$N_3=¬(B N_1)$、$Y=¬(N_2 N_3)$ とすれば $Y=A⊕ B$ になる。各NAND2はPMOS並列2本とNMOS直列2本で構成したため、全体では16 MOSFETである。

#table(columns: 4, [A], [B], [NOR], [XOR], [0], [0], [1], [0], [0], [1], [0], [1], [1], [0], [0], [1], [1], [1], [0], [0])

== LTspice結果

LTspiceでNOR回路とXOR回路を個別のASCファイルに作成し、それぞれ0〜40 µsの過渡解析を行った。入力AとBの周期をそれぞれ40 µsと20 µsに設定し、00、01、10、11の全組合せを確認した。NORは00のときだけHigh、XORは入力が異なる01と10のときだけHighとなり、真理値表と一致した。出力の遷移時間はMOSモデルと負荷条件に依存する。

#figure(image("sourcefig/ltspice_nor.png", width: 85%), caption: [LTspiceのNOR過渡解析。赤のV(Y)はA=B=0の区間でのみHighとなる。])
#figure(image("sourcefig/ltspice_xor.png", width: 85%), caption: [LTspiceのXOR過渡解析。赤のV(Y)は入力AとBが異なる区間でHighとなる。])

== 結論

NORの直列PMOS・並列NMOSと、NANDゲート4段によるXORの構成を確認した。LTspice出力は4通りの入力組合せで期待する論理値を示した。より実デバイスに近い遅延や消費電力を得るには、製造プロセスに対応したMOSFETモデルと負荷条件が必要である。
