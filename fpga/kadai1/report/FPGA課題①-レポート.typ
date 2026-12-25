#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 22mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "FPGA課題① 半加算器"
#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

= 1. HDLソースファイル

半加算器をVHDLで記述した。入力はA・B、出力は和V_Sと桁上がりV_Cである。


```vhdl
library IEEE;
use IEEE.std_logic_1164.all;

entity HALF_ADDER is

port(
    A,B 	:in 	std_logic;
	 V_S,V_C	:out	std_logic
);
end HALF_ADDER;

architecture DATALOW of HALF_ADDER is
    signal C,D: std_logic;

begin
    C <= A or B;
    D <= A nand B;
    V_C <= not D;
    V_S <= C and D;
end DATALOW;
```

#figure(image("../回路図.png", width: 85%), caption: [半加算器の回路図。])

\

#table(columns: 4, [A], [B], [V_S], [V_C],
  [0], [0], [0], [0], [0], [1], [1], [0],
  [1], [0], [1], [0], [1], [1], [0], [1])

= 2. シミュレーション結果と確認

QuartusのSimulation Waveform Editorで、0〜1000 nsの範囲を確認した。
入力A・Bはいずれも周期100 nsで位相をずらして与えられており、
100 nsごとに次の4区間が繰り返される。

- 0〜30 ns：A=0、B=1、S=1、C=0
- 30〜50 ns：A=0、B=0、S=0、C=0
- 50〜80 ns：A=1、B=0、S=1、C=0
- 80〜100 ns：A=1、B=1、S=0、C=1

#figure(image("../シミュレーション.png", width: 100%), caption: [シミュレーション波形。])

なお波形上の出力名はS（和）・C（桁上がり）で、HDLのV_S・V_Cに対応する。
HDL内部信号C（A or B）とは別物である。
入力00・01・10・11の全組合せで、Sは入力が異なる区間でのみHigh、
CはA=B=1の区間でのみHighとなり、真理値表と一致した。

= 3. 動作確認の写真と確認

FPGAボード（DE10-Lite、MAX 10 10M50DAF484C7G）へ書き込み、スイッチSW0・SW1で入力A・Bを与え、LEDでV_S・V_Cを確認した。


#figure(image("../00.jpg", width: 70%), caption: [A=0、B=0：LEDRは全て消灯（V_S=0、V_C=0）。])
#figure(image("../01.jpg", width: 70%), caption: [A=0、B=1：LEDR8とLEDR0が点灯（V_S=1、V_C=0）。])
#figure(image("../10.jpg", width: 70%), caption: [A=1、B=0：LEDR8とLEDR0が点灯（V_S=1、V_C=0）。])
#figure(image("../11.jpg", width: 70%), caption: [A=1、B=1：LEDR9とLEDR1が点灯（V_S=0、V_C=1）。])

全組合せで真理値表どおりの点灯となり、半加算器として動作することを確認した。
