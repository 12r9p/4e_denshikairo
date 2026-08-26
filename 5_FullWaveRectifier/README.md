# 課題5 全波整流回路

`*.cir` は LTspice の netlist として開ける解析用ファイルです。LTspice で実行し、波形を画像として `report/` に保存してから `report/report.typ` をコンパイルしてください。

- `01_half_wave.cir`: 課題1、降圧トランス＋単相半波整流
- `02_bridge.cir`: 課題2、ダイオードブリッジとゼロクロスひずみ
- `03_capacitor.cir`: 課題3、平滑コンデンサ
- `04_design_50V_5A.cir`: 課題4、50 VDC・5 A設計例

課題4の設計値は、二次側ピーク約58 V、負荷10 Ω、全波整流周波数100 Hz、C=22 mF、L=10 μHとした。LTspice解析では出力約52.3 V、負荷電流約5.23 A、リップル約1 Vとなった。
