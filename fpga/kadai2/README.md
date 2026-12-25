# FPGA課題②

## ファイル

- `half_adder_behavioral.vhd`: 半加算器の動作記述
- `tb_half_adder.vhd`: 4組合せを検査するテストベンチ
- `sim/waveform.vcd`: GHDL の VCD 出力
- `report/sourcefig/waveform.png`: VCD から作成した波形図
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

課題①と課題②は entity 名がどちらも `HALF_ADDER` です。同じ VHDL プロジェクトに両方のソースを追加すると entity が重複するため、課題ごとに分けてください。
