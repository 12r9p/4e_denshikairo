# FPGA課題②

## ファイル

- `half_adder_behavioral.vhd`: 半加算器の動的記述（entity名 `HALF_ADDER_BEHAVIORAL`）
- `tb_half_adder.vhd`: 4組合せを検査するテストベンチ
- `sim/waveform.vcd`: GHDL の VCD 出力
- `report/回路図.png`, `report/シミュレーション.png`: Quartus の画面（原本）
- `report/sourcefig/circuit.png`, `report/sourcefig/simulation.png`: レポート用に切り抜いた図
- `report/report.typ`, `report/report.pdf`: 説明レポート

## GHDL での再実行

リポジトリの `fpga/kadai2` ディレクトリで実行する。

```sh
mkdir -p sim
cd sim
ghdl -a --std=08 ../half_adder_behavioral.vhd ../tb_half_adder.vhd
ghdl -e --std=08 TB_HALF_ADDER
ghdl -r --std=08 TB_HALF_ADDER --vcd=waveform.vcd --stop-time=400ns
```

## 注意

課題②の entity 名は、課題①の `HALF_ADDER` と同一プロジェクトに置けるよう `HALF_ADDER_BEHAVIORAL` としています。
