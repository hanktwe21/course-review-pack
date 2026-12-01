#import "template.typ": *
#show: style

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(1.2cm)
  #align(center)[
    #text(size: 11pt, fill: gray)[上海科技大学 · 生物医学电子学 I（Fall 2026）]
    #v(1.0cm)
    #text(size: 30pt, weight: "bold", fill: accent-d)[期中考试复习资料]
    #v(0.4cm)
    #text(size: 13pt, fill: gray)[电路分析基础 · 运算放大器 · 一阶电路]
    #v(1.4cm)
    #line(length: 60%, stroke: 1.2pt + accent)
    #v(1.2cm)
  ]
  #align(center)[
    #block(width: 78%, fill: bg-blue, radius: 4pt, inset: 16pt, stroke: 0.8pt + rgb("#BBD4EA"))[
      #set text(size: 10pt)
      #grid(columns: (5.6em, 1fr), column-gutter: 9pt, row-gutter: 7pt,
        [*考试形式*], [闭卷，期中成绩占 35%],
        [*考查范围*], [前半学期全部内容，以作业与课堂例题的知识点为主],
        [*教材*], [Alexander & Sadiku, _Fundamentals of Electric Circuits_],
        [*建议用法*], [第 1 章知识地图 → 逐章正文 → 第 7 章公式卡 → 第 8 章模拟卷自测],
      )
    ]
  ]
  #v(1.6cm)
  #align(center)[#text(size: 9pt, fill: gray)[整理日期：2026 年 11 月 2 日]]
]

#outline(title: [目　录], depth: 2, indent: 1.2em)

// ---------- 正文 ----------
#include "ch0.typ"
#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
#include "ch7.typ"
