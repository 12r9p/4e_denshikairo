#import "@preview/js:0.1.3": *
#set page(paper: "a4", margin: 22mm, numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#show: js.with(lang: "ja", seriffont-cjk: "Harano Aji Mincho", sansfont-cjk: "Harano Aji Gothic")
#let title = "10. 演算増幅器"
#align(center, text(size: 15pt, weight: "bold", [#title]))
#v(1em)
#align(right, [作成者：佐藤 匠\ 作成日：#datetime.today().display("[year]年[month]月[day]日")])

== 課題1：非反転増幅器と電圧フォロワ

非反転増幅器の閉ループ電圧利得は $A_v=1+R_2/R_1$ である。配布資料の値 $R_1=10$ kΩ、$R_2=100$ kΩ を代入すると $A_v=11$ となる。入力0.1 Vpeakに対し、LTspiceの出力は約1.097 Vpeakで、測定利得は10.97 V/Vとなり理論値とよく一致した。電圧フォロワは出力を反転入力へ戻すため $A_v≈1$ であり、0.5 Vpeak入力に対して約0.5 Vpeakを出力した。

#figure(image("sourcefig/circuits.svg", width: 100%), caption: [LTspice回路図を再現した接続図。非反転増幅器のネイティブ回路図 `task1_noninverting.asc` でAD795を解析。])
#figure(image("sourcefig/gains.svg", width: 100%), caption: [LTspiceトランジェント出力。非反転増幅器は約11倍、フォロワは約1倍。])

== 課題2：積分回路と微分回路

積分回路は入力抵抗と帰還コンデンサで構成する。反転入力が仮想接地に保たれる範囲では、コンデンサ電流が入力電圧に比例するため、方形波入力に対して出力は傾きの一定なランプとなる。実回路の帰還抵抗 $R_f=100$ kΩ は直流利得を有限にし、オフセットによる積分飽和を抑える。一方、今回の指定条件（$R=10$ kΩ、$C=1$ nF、入力±1 V、半周期1 ms）では、理想傾きの概算が $1/(R C)=10^5$ V/s となる。このため出力は約0.1 msで電源振幅に達し、全周期の波形では飽和が見える。

#figure(image("sourcefig/integrator.svg", width: 100%), caption: [LTspice積分回路の過渡波形。指定入力と部品値では出力飽和が生じる。])

微分回路では入力コンデンサ電流が入力の変化率に比例する。方形波の立上がり・立下がりで極性の異なるパルスが現れ、その間はほぼ0 Vへ戻る。実回路では入力抵抗と帰還抵抗が高周波利得を制限する。

#figure(image("sourcefig/differentiator.svg", width: 100%), caption: [LTspice微分回路の過渡応答。立上りと立下りで逆極性の過渡パルスが現れる。])

== 課題3：周波数特性

積分器の理想伝達関数は $H_I(j ω)=-1/(j ω R C)$ で、周波数が1桁上がるごとに利得は約20 dB低下する。微分器は $H_D(j ω)=-j ω R_f C$ で、理想範囲では1桁ごとに約20 dB上昇する。LTspiceのAC解析では、実回路の抵抗とオペアンプの帯域によって両端の傾きが制限される。

#figure(image("sourcefig/frequency.svg", width: 100%), caption: [LTspice AC解析。積分回路と微分回路の出力振幅を周波数で比較。])

== 課題4：三角波とPWM

積分器へ一定振幅の矩形波を入力すると、各半周期にコンデンサがほぼ一定電流で充放電するので出力電圧が直線的に増減し、三角波となる。コンパレータで正弦波と三角波を比較すると、正弦波が三角波を上回る時間だけ出力がHighとなる。したがって正弦波の瞬時値に応じてPWMのデューティ比が変わる。PWMはDCモータ速度制御、DC-DCコンバータやインバータのスイッチ駆動、Class-D音声増幅などで使われる。

本課題では三角波発生器の動作原理を上記の積分関係から説明した。教材指定のAD795接続では発振条件がモデルと初期状態に敏感なため、Task 4の発振回路波形は定量結果として掲載せず、LTspiceで収束を確認できた課題1〜3の波形を図示した。

== 結論

LTspice過渡解析では、非反転増幅器の利得と電圧フォロワのユニティゲインが理論式に一致した。積分器・微分器の時間応答とAC応答は、それぞれコンデンサの蓄積電荷と電流に基づく動作を示した。積分回路の出力飽和は指定値の $R C$ と方形波周期から予測できる。
