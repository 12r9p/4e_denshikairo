#import "@preview/js:0.1.3": *
#import "@preview/codelst:2.0.2": *
#show: js.with(
  lang: "ja",
  seriffont-cjk: "Harano Aji Mincho",
  sansfont-cjk: "Harano Aji Gothic"
)
#set page(paper: "a4", numbering: "1")
#set text(lang: "ja", region: "JP")
#set heading(numbering: none)
#set figure(numbering: "1", supplement: [図])
// 図とキャプションの間のスペースを調整
#set figure(gap: -1em)


// ========== ここを編集 ==========
#let title = "1. RLC 回路の入力と解析"
#let author = "佐藤 匠"
// ================================

#set page(paper: "a4", margin: 25mm)
#set text(lang: "ja")
#align(center, text(size: 14pt, weight: "bold", [#title]))
#v(2em)
#align(right, [
  作成者： #author
  
  提出日： #datetime.today().display("[year]年[month]月[day]日")
])

#v(2em)

//========= Header ================

== 課題1.

LTspice を用いて、R1 = R2 = R3 = R4 = 1 kΩ、C1 = 200 nF、L1 = 200 mH の回路を作成した。
入力電圧 V1 は SINE(0 1 1k) とし、DC 解析、AC 解析、過渡解析を行った。

解析条件は次の通りである。

- DC 解析: `!.dc V1 -10 10 100m`
- AC 解析: `!.ac dec 51 1 1MEG`
- 過渡解析: `!.tran 0 3m 0 3u`

図 @fig-circuit に作成した回路を示す。

#figure(
  image("circuit.png", width: 90%),
  caption: [作成した R-R, R-C, R-L 回路]
)<fig-circuit>

図 @fig-dc, 図 @fig-ac, 図 @fig-trans に、各解析結果を示す。

#figure(
  image("DCkaiseki.png", width: 90%),
  caption: [DC 解析結果]
)<fig-dc>

#figure(
  image("ACkaiseki.png", width: 90%),
  caption: [AC 解析結果]
)<fig-ac>

#figure(
  image("katokaiseki.png", width: 90%),
  caption: [過渡解析結果]
)<fig-trans>
\
DC 解析では、入力電圧 V1 を -10 V から +10 V まで線形に掃引しているため、回路内の各節点電圧も入力に対して直線的に変化している。
図 @fig-dc では、V(input) が傾き 1 の直線、V(r1) が入力に対して約 1/2 の傾き、V(l1) がほぼ 0 V となっている。
これは、抵抗による分圧と、直流ではインダクタが短絡に近い振る舞いをすることと整合している。
また、コンデンサは直流を通さないため、コンデンサ側の節点電位が入力電位に近い形で現れている。

\

AC 解析では、周波数を変化させたときの利得と位相を確認した。
低周波ではコンデンサのリアクタンスが大きく、インダクタのリアクタンスが小さいため、V(c1) は入力に近く、V(l1) は小さい。
一方、高周波ではコンデンサのリアクタンスが小さくなって V(c1) が減少し、インダクタのリアクタンスが大きくなって V(l1) が増加する。
図 @fig-ac の形状は、$f_0 = 1 / (2 pi sqrt(L C))$ で与えられる共振付近の応答変化と一致する。
$ f_0 = 1 / (2 pi sqrt((200 "mH")(200 "nF"))) $
より、共振周波数は約 796 Hz である。
したがって、図 @fig-ac で 1 kHz 付近に利得と位相の変化が現れることは妥当である。
V(r1) がほぼ一定の -6 dB 近傍を保っているのは、R1 と他の素子の合成インピーダンスによる分圧が主に働いているためである。

\

過渡解析では、0 〜 3 ms の範囲で 1 kHz の正弦波が 3 周期分表示されている。
図 @fig-trans では、入力電圧に対して V(c1) は遅れ、V(l1) は進む形で波形が現れている。
これは、コンデンサでは $i_C = C d v_C / d t$、インダクタでは $v_L = L d i_L / d t$ であるためで、
コンデンサ電流はコンデンサ電圧より 90°進み、インダクタ電流はインダクタ電圧より 90°遅れる。
したがって、C1 と L1 の電圧波形だけでなく、電流波形もこの位相関係に従うはずであり、波形の向きと遅れ・進みは理論と一致している。

必要であれば、LTspice で I(C1) と I(L1) を追加表示することで、C1 と L1 の電流波形も確認できる。

\
以上より、作成した回路と各解析結果は妥当であると判断できる。

