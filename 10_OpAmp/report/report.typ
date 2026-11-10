#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 22mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "10. 演算増幅器"
#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

= 課題1：非反転増幅器と電圧フォロワ

非反転増幅器の閉ループ電圧利得は $A_v=1+R_2/R_1$ である。配布資料の値 $R_1=10$ kΩ、$R_2=100$ kΩ を代入すると $A_v=11$ となる。入力と非反転入力の間には $R_3=10$ Ω が直列に入るが、オペアンプの入力電流が小さいため利得への影響はほぼない。入力0.1 Vpeakに対し、LTspiceの出力は約1.097 Vpeakで、測定利得は10.97 V/Vとなり理論値とよく一致した。電圧フォロワは出力を反転入力へ戻すため $A_v≈1$ であり、0.5 Vpeak入力に対して約0.5 Vpeakを出力した。

#figure(image("sourcefig/ltspice_task1_noninverting_schematic.png", width: 100%), caption: [LTspiceで作成した非反転増幅器の回路図。])
#figure(image("sourcefig/ltspice_task1_noninverting.png", width: 100%), caption: [非反転増幅器のLTspiceトランジェント解析。入力約0.1 Vpeakに対し出力は約1.1 Vpeak。])
#figure(image("sourcefig/ltspice_task1_follower_schematic.png", width: 100%), caption: [LTspiceで作成した電圧フォロワの回路図。])
#figure(image("sourcefig/ltspice_task1_follower.png", width: 100%), caption: [電圧フォロワのLTspiceトランジェント解析。入力と出力が重なり、電圧利得は約1となる。])

= 課題2：積分回路と微分回路

積分回路は入力抵抗と帰還コンデンサで構成する。反転入力が仮想接地に保たれる範囲では、コンデンサ電流が入力電圧に比例するため、方形波入力に対して出力は傾きの一定なランプとなる。実回路の帰還抵抗 $R_f=100$ kΩ は直流利得を有限にし、オフセットによる積分飽和を抑える。今回の指定条件（$R=10$ kΩ、$C=1$ nF、入力±1 V、半周期1 ms）では、理想傾きの概算が $1/(R C)=10^5$ V/s となる。このため出力は約0.1 msで電源振幅に達し、LTspiceの全周期波形では電源飽和が見える。

#figure(image("sourcefig/ltspice_task2_integrator_schematic.png", width: 100%), caption: [LTspiceで作成した積分器の回路図。])
#figure(image("sourcefig/ltspice_task2_integrator.png", width: 100%), caption: [LTspiceの積分器過渡応答。緑が入力、青が出力。立上り直後は積分傾斜が急で、出力が電源電圧に達する。])

微分回路では入力コンデンサ電流が入力の変化率に比例する。方形波の立上がり・立下がりで極性の異なるパルスが現れ、その間はほぼ0 Vへ戻る。実回路では入力抵抗と帰還抵抗が高周波利得を制限する。

#figure(image("sourcefig/ltspice_task2_differentiator_schematic.png", width: 100%), caption: [LTspiceで作成した微分器の回路図。])
#figure(image("sourcefig/ltspice_task2_differentiator.png", width: 100%), caption: [LTspiceの微分器過渡応答。緑が入力、青が出力。立上りと立下りで逆極性の過渡パルスが現れる。])

= 課題3：周波数特性

積分器の理想伝達関数は $H_I(j ω)=-1/(j ω R C)$ で、周波数が1桁上がるごとに利得は約20 dB低下する。実回路では $R_f=100$ kΩ、$C=1$ nF による折点が $f=1/(2 π R_f C)≈1.59$ kHz となり、それより低い領域の利得は約20 dBで平坦になる。微分器は低周波側で $H_D(j ω)≈-j ω R_f C$ となり、1桁ごとに約20 dB上昇する。$R_{in}=10$ kΩ、$C=1$ nF から $f=1/(2 π R_{in} C)≈15.9$ kHz 付近で上昇が止まり、利得は $R_f/R_{in}≈10$（20 dB）に近づく。LTspiceのAC解析でもこの傾向が見られ、高域ではオペアンプの帯域の影響で利得が低下する。

#figure(image("sourcefig/ltspice_task3_integrator_ac_schematic.png", width: 100%), caption: [LTspice AC解析に使用した積分器の回路図。])
#figure(image("sourcefig/ltspice_task3_integrator_ac.png", width: 100%), caption: [LTspice AC解析による積分器の出力利得と位相。])
#figure(image("sourcefig/ltspice_task3_differentiator_ac_schematic.png", width: 100%), caption: [LTspice AC解析に使用した微分器の回路図。])
#figure(image("sourcefig/ltspice_task3_differentiator_ac.png", width: 100%), caption: [LTspice AC解析による微分器の出力利得と位相。])

= 課題4：三角波とPWM

積分器へ一定振幅の矩形波を入力すると、各半周期にコンデンサがほぼ一定電流で充放電するので出力電圧が直線的に増減し、三角波となる。コンパレータで正弦波と三角波を比較すると、正弦波が三角波を上回る時間だけ出力がHighとなる。したがって正弦波の瞬時値に応じてPWMのデューティ比が変わる。PWMはDCモータ速度制御、DC-DCコンバータやインバータのスイッチ駆動、Class-D音声増幅などで使われる。

発振回路では、ヒステリシスを持つ比較器の出力が正負の一定電圧を切り替え、その矩形波が抵抗を介して積分器のコンデンサをほぼ一定電流で充放電する。これにより比較器のしきい値間を直線的に往復する三角波が得られる。三角波と正弦波を比較するPWM回路では、正弦波が三角波を上回る時間の割合が変化し、正弦波の振幅に応じたデューティ比となる。したがって、三角波はPWMの搬送波として働く。この方式はClass-D音声増幅やスイッチング電源に用いられ、モーター速度もPWMのデューティ比で制御できる。

== 参考文献

- Texas Instruments, [#link("https://www.ti.com/lit/ug/slou032a/slou032a.pdf")[The TPA005D02 Audio Power Amplifier Evaluation Module User's Guide]], Class-D PWMの三角波比較方式（2026年11月11日閲覧）。
- Microchip Technology, [#link("https://www.microchip.com/en-us/application-notes/an807")[AN807: Low-Cost DC Motor Speed Control with CMOS ICs]], PWMによるDCモーター速度制御（2026年11月11日閲覧）。
