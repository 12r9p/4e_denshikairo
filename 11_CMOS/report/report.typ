#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 22mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "11. CMOS論理回路"
#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

= 課題1：CMOS NOR

CMOS NOR回路ではPMOSを直列、NMOSを並列に接続した。A=B=0のときにだけ出力を電源へ接続し、AまたはBが1なら出力をGNDへ引き下げる。論理式は $Y=¬(A+B)$ である。

両課題に共通して教育用の簡易Level-1 MOSFETモデルを用いた。NMOSは $V_T=0.7$ V、$K_P=120 μ A/V^2$、PMOSは $V_T=-0.7$ V、$K_P=50 μ A/V^2$、電源電圧は5 Vとした。このモデルはプロセス固有のデバイスモデルではない。

#figure(image("sourcefig/ltspice_nor_schematic.png", width: 100%), caption: [LTspiceのCMOS NOR回路図。入力A・Bを各MOSFETのゲートに接続した。])

#table(columns: 3, [A], [B], [Y], [0], [0], [1], [0], [1], [0], [1], [0], [0], [1], [1], [0])

LTspiceでNOR回路を個別のASCファイルに作成し、0〜40 µsの過渡解析を行った。入力AとBの周期をそれぞれ40 µsと20 µsに設定し、00、01、10、11の全組合せを確認した。出力Yは00のときだけHighとなり、真理値表と一致した。出力の遷移時間はMOSモデルと負荷条件に依存する。

#figure(image("sourcefig/ltspice_nor.png", width: 85%), caption: [LTspiceのNOR過渡解析。入力A・Bと出力Yを縦に配置した。YはA=B=0の区間でのみHighとなる。])

= 課題2：CMOS XOR

XORは4個のCMOS NAND2を接続して構成した。$N_1=¬(A B)$、$N_2=¬(A N_1)$、$N_3=¬(B N_1)$、$Y=¬(N_2 N_3)$ とすれば $Y=A⊕ B$ になる。各NAND2はPMOS並列2本とNMOS直列2本で構成したため、全体では16 MOSFETである。MOSモデルと電源電圧は課題1と同じ条件を用いた。

#figure(image("sourcefig/ltspice_xor_schematic.png", width: 100%), caption: [LTspiceのCMOS XOR回路図。NAND2サブ回路4段で構成した。])

#table(columns: 3, [A], [B], [Y], [0], [0], [0], [0], [1], [1], [1], [0], [1], [1], [1], [0])

LTspiceでXOR回路を個別のASCファイルに作成し、0〜40 µsの過渡解析を行った。入力AとBの周期はそれぞれ40 µsと20 µsであり、00、01、10、11の全組合せを確認した。出力Yは入力が異なる01と10のときだけHighとなり、真理値表と一致した。出力の遷移時間はMOSモデルと負荷条件に依存する。

#figure(image("sourcefig/ltspice_xor.png", width: 85%), caption: [LTspiceのXOR過渡解析。入力A・Bと出力Yを縦に配置した。Yは入力AとBが異なる区間でHighとなる。])
