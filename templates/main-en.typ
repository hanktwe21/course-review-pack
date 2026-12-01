#import "template.typ": *
#show: style

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(1.6cm)
  #align(center)[
    #text(size: 11pt, fill: gray)[上海科技大学 · SI 140A 概率论与数理统计（Fall 2026）]
    #v(1.0cm)
    #text(size: 30pt, weight: "bold", fill: accent-d)[期中考试复习资料]
    #v(0.4cm)
    #text(size: 13pt, fill: gray)[概率与计数 · 条件概率 · 随机变量 · 期望与方差]
    #v(1.2cm)
    #line(length: 60%, stroke: 1.2pt + accent)
    #v(1.2cm)
  ]
  #align(center)[
    #block(width: 80%, fill: bg-blue, radius: 4pt, inset: 16pt, stroke: 0.8pt + rgb("#BBD4EA"))[
      #set text(size: 10pt)
      #grid(columns: (5.6em, 1fr), column-gutter: 9pt, row-gutter: 7pt,
        [*考试语言*], [全英文试卷，解答也用英文写（本资料用中文讲解，关键术语与句型标注英文）],
        [*命题来源*], [老师明确：约 70% 的题目来自作业原题及其变形（本资料每节都标了来源作业）],
        [*考查范围*], [Blitzstein & Hwang 第 1–4 章：概率与计数、条件概率与独立性、随机变量与分布、期望与方差],
        [*建议用法*], [先按章过知识点与英文句式 → 做每节作业原题 → 2025 真题（第 5 章）→ 2024/2023 自测卷限时 100 分钟],
      )
    ]
  ]
  #v(1.4cm)
  #align(center)[#text(size: 9pt, fill: gray)[整理日期：2026 年 11 月 7 日]]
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
