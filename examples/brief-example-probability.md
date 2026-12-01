# SI140A 概率论与数理统计 · 期中复习资料 —— 写作任务书（brief）

> 读完这份文件再动手。所有写手都要遵守同一套版式、符号、术语与"中英混排"规则。

## 1. 一句话目标

给一个水平普通的大学生做**期中复习资料**：中文讲解、通俗易懂、覆盖全面；但**考试是全英文的**，
所以关键术语必须写成 `**中文**（English）`，每道例题的解答用**英文**写（就是考场上要抄上去的答案），
再配中文的读题提示与易错点。**老师明确说：考试约 70% 的题目来自作业原题及其变形**，
所以每一节都要有"作业原题精讲"，题型要按作业来。

## 2. 考试情报（已确认）

- 课程：SI 140A Probability & Statistics for EECS，Fall 2026，教师 文鼎柱 / 吴幼龙。
- 期中：100 分钟，全英文，8 道题（10-20 分），总分 100；成绩占比 30%。
- 范围：**Blitzstein & Hwang 第 1–4 章**（对应讲义 L1–L4）：概率与计数、条件概率/独立/Bayes、随机变量与分布、期望与方差。
  - 依据：2025、2024、2023 三份期中真题全部只考这四块（连续型、联合分布、统计推断都没考）。
  - 连续型随机变量（L5）不在本次期中范围，**不要写**；联合分布只在"独立性/多维随机变量"这一必要层次出现（作业 HW6 有）。
- 试卷最后一页是**公式表**（Bayes 表 + LOTP 表 + 常见分布 PMF/PDF/均值/方差表）。考试能查表，所以不要背公式表，重点是"**选哪个公式**"和"**怎么推**"。
- 真题风格（三份卷子共同点）：
  1. 前 1-2 题是**事件概率/集合运算/独立性代数推导**（10 分）
  2. 必有 **Bayes / 条件概率 / 两步实验**（10-20 分）
  3. 必有 **随机变量 PMF/CDF、常见分布**（10-15 分）
  4. 必有 **期望/方差/指示变量**（15-20 分）
  5. 难题是**递推/条件化建模**（赌徒破产、分支过程、pattern matching、随机游走）

## 3. 文件与章号分配（章号手写在标题里，不用 typst 自动编号）

| 文件 | 标题 | 负责人 |
|---|---|---|
| ch0.typ | 第 1 章 概率与计数 (Probability and Counting) | writer-signals |
| ch1.typ | 第 2 章 条件概率、独立性与 Bayes 公式 | writer-basicsig |
| ch2.typ | 第 3 章 随机变量与常见分布 | writer-theorems |
| ch3.typ | 第 4 章 期望、方差与指示变量 | writer-analysis |
| ch4.typ | 第 5 章 2025 期中真题全解（8 题） | writer-opamp |
| ch5.typ | 第 6 章 公式速查卡 + 英文答题句式手册 | writer-basics |
| ch6.typ | 第 7 章 自测卷 A：2024 Fall 期中（含答案） | writer-firstorder |
| ch7.typ | 第 8 章 自测卷 B：2023 Spring 期中（含答案） | lead |

**注意：本册没有"第 1 章 复习计划"**（用户明确不要），ch0 直接从第 1 章正文开始。

## 4. 每章固定写法

1. 一级标题 `= 第N章 中文标题（English Title）`
2. 开头一个"本章一句话"块（不用宏，直接用 block，见 ch0 示例），再列 `#tag[必考]` `#tag[常考]`。
3. 小节 `== N.1 ...`，每节按下述三段式：
   - **是什么 / 定义**：中文讲清 + 英文术语 + 公式
   - **怎么用 / 判据**：编号步骤（考场可直接照做）
   - **例题**：`#ex("例题标题")[ 中文读题提示 + #eng[英文标准解答] + #cn[中文要点/易错] ]`
4. 每一节末尾（或章内专节）放 **作业原题**：`#hwtag(3)` 标记 + 题面中文概括 + 完整英文解答。
5. 章末：`== 本章自测清单` + 8–12 条 `#chk[...]`；再给一张 **英文术语表**（`#table` 三列：中文 / English / 一句话解释）。
6. 章末最后一行注明来源：`#text(size: 8.5pt, fill: gray)[来源：Lecture L1（p6–p51）、Homework 1]`

## 5. 写作风格与"中英混排"硬规则

- 正文中文；**每个专业术语第一次出现**写成 `#term("条件概率", "conditional probability")`（= **条件概率**（conditional probability））。
  之后可只用中文。
- 例题解答一律用英文（`#eng[...]`），句式按考场标准：`By the law of total probability,` / `Since $A$ and $B$ are independent,` /
  `Let $X$ be the number of ...` / `By the fundamental bridge,` / `Therefore, $\Pr(...) = ...$`。
- 英文解答里公式用 Typst 数学模式，中文不混进 `$...$`。
- 数学符号统一：$\Pr$（事件概率）、$E[X]$、$\operatorname{Var}(X)$、$p_X(x)$、$F_X(x)$、$\sim$、$\binom{n}{k}$、$\Omega$（样本空间）、$A^c$（补集）、$A \cup B$、$A \cap B$、$A \triangle B$（对称差）、$I_A$（指示变量）、$\lambda$、$\mu$、$\sigma^2$。
- 少用"显然/易得"；每个结论都要说清"为什么"和"什么时候能用"。
- 口语化、给记忆钩子（口诀、类比），但不要卖萌。

## 6. Typst 语法速查（踩过的坑，务必照做）

- 章文件开头：`#import "template.typ": *`
- 宏：`#kw[..]`（重点加粗）、`#fx[$..$]`（居中浅蓝公式块）、`#tip[..]`、`#warn[..]`、`#ex("标题")[..]`、`#ans[..]`、`#tag[..]`、`#chk[..]`（☐ 复选框）
- **本册新增宏**：
  - `#term("中文", "english")` → **中文**（english）
  - `#eng[英文解答]` / `#eng(title: "Proof")[..]` → 绿色英文解答框
  - `#cn[中文旁注]` → 灰色中文提示框
  - `#phrase("English sentence", [中文解释])` → 考试句型卡
  - `#hwtag(3)` → 红色"作业 3"标签
- `//` 在任何位置（**包括 `$...$` 数学里**）都是注释 → 除法写 `\/` 或 `slash`
- 反斜杠希腊字母不存在：写 `delta`、`alpha`、`lambda`、`mu`、`sigma`
- 粗体只用 `*单星号*`；`**双星号**` 无效；`*（1）*` 这类"相邻星号"会报 unclosed delimiter，编号与粗体要分开写
- `#ex` 默认 `breakable: true`，长例题要 `#block(breakable: false)[#ex(...)[...]]`
- 表格：`#table(columns: (auto, 1fr, 1fr), ..)`；列宽别用 `//`
- 图：`#fig("figure_name", [图题], w: 58%)`（图在 `fig/` 下，图题自动编号"图 N"；正文不要写死"图 3-1"）
- 编译自检：
  ```
  ../../../.tmp/typst-aarch64-apple-darwin/typst compile --input ch=chN preview.typ /tmp/chN.pdf
  ../../../.tmp/typst-aarch64-apple-darwin/typst compile --format png --ppi 100 --input ch=chN preview.typ "/tmp/cN-{p}.png"
  ```
  然后 `read_image` 逐页检查（无溢出/无孤行/公式不超宽/图题不分离），删掉 `/tmp` 产物。

## 7. 素材位置与读取方法

- 讲义（Beamer 幻灯片 + 手写批注，**必须渲染成图片看**）：
  `/Users/hanktian/Desktop/复习资料/概率论和统计/Lecture/L1-2026Fall-handwriting.pdf` … `L4-...pdf`
  - 渲染命令（本目录下）：
    ```
    PY=/Users/hanktian/.dsh/dsh-runtimes/dsh-primary-runtime/dependencies/python/bin/python3
    PYTHONPATH=/Users/hanktian/Desktop/复习资料/.tmp/pylibs2 $PY tools/renderpdf.py <pdf> /tmp/out <first> <last> 2200
    ```
    然后 `read_image` 看 `/tmp/out/xxx_pNN.png`。
- 作业（**有文字层**，直接抽文字即可）：`概率论和统计/Hw/Hw1.pdf` … `Hw7-2.pdf`，
  另有 `Hw/main*.tex` 是**带完整解答的 LaTeX 源码**（HW3=main-5, HW4=main-4, HW5=main-3, HW6=main-2, HW7=main）。
  已抽好的全文在 `/Users/hanktian/Desktop/复习资料/.tmp/prob/hw_all_text.txt`。
- 真题：
  - `2025_SI140A_Midterm.pdf`（文字层可抽，但公式会乱，**建议按页渲染成图看**）→ 第 5 章例题来源
  - `2024_SI140A_Midterm.pdf`（**扫描件，无文字层**，必须渲染图片读）→ 第 7 章自测卷 A
  - `Midterm-2023-Spring.pdf`（有文字层）→ 第 8 章自测卷 B（lead 写）
  - 2025/2023 的纯文字抽取结果：`.tmp/prob/2025_SI140A_Midterm_clean.txt`、`Midterm-2023-Spring_clean.txt`
- 公式表（试卷最后一页，可直接引用）：见 `.tmp/prob/2025_SI140A_Midterm_clean.txt` 末尾 Table 1/2 + 分布表。

## 8. 各章内容要点（严格按此覆盖，★ 为考试高频）

### ch0 第 1 章 概率与计数（L1；HW1）
1. 样本空间 $\Omega$、事件、集合运算（并/交/补/差/对称差 $A\triangle B$）、De Morgan；Venn 图。
2. 概率的公理化定义（3 条公理）+ 性质：$P(A^c)=1-P(A)$、单调性、加法公式、容斥、Bonferroni、Boole 不等式。
3. **计数三大件** ★：有序/无序 × 有放回/无放回（4 种，$n^k$、$\frac{n!}{(n-k)!}$、$\binom{n}{k}$、$\binom{n+k-1}{k}$）；区分"球可区分/不可区分"。
4. 二项式定理、多项式系数、story proof（组合恒等式的故事证明）。
5. 经典模型 ★：生日问题（含多人同生日）、抽球、stick-breaking 几何概率、密码/哈希碰撞。
6. 容斥原理与"至少一个"型问题（配合指示变量伏笔）。
7. 例题：用 2025 真题 Q1（对称差）作为本章例题之一；作业原题：HW1 P1/P2/P3/P4/P5。
8. 图：`venn_axioms`、`counting_tree`、`birthday_curve`。

### ch1 第 2 章 条件概率、独立性与 Bayes（L2；HW2、HW3、HW4）
1. 条件概率定义与三条性质（它本身是概率）★；乘法法则（chain rule）。
2. **全概率公式 LOTP** ★★（按"谁划分样本空间"选分组）与 **Bayes 公式** ★★（先验→后验；树图法）。
3. 独立性：两事件、多事件、**两两独立 vs 相互独立** ★、条件独立、独立与互斥的区别；补集独立；条件独立不推出独立也不反之。
4. 条件化作为工具 ★：赌徒破产、随机游走递推、分支过程（用首步分析法 first-step analysis）。
5. 经典悖论：Bertrand 盒子、男孩女孩悖论、Monty Hall（含主持人偏好）、Simpson 悖论、三人成虎。
6. 例题：2025 Q2（双头硬币）、Q4（赌徒领先 2 美元 < 1/4）作为本章例题；作业原题 HW2 P1–P4、HW3 P1–P4、HW4 P1–P5 精选 4-5 道。
7. 图：`tree_lotp`、`independence_disjoint`、`bayes_tree`、`monty_hall`。

### ch2 第 3 章 随机变量与常见分布（L3；HW5、HW6 P1–P3）
1. 随机变量定义、离散型 PMF、CDF ★（性质、$F(x)=P(X\le x)$、阶梯函数、$P(a<X\le b)$）。
2. Bernoulli、指示变量、Binomial ★（故事、PMF、期望方差伏笔）、Hypergeometric ★（与 Binomial 的区别与联系、$m\to\infty$ 极限）。
3. 离散均匀、Zipf；函数的分布 $Y=g(X)$（PMF 变换）。
4. 独立性：随机变量独立定义、iid、多变量独立、两两 vs 相互（HW6 P1）；独立时 $P(X\in A, Y\in B)=P(X\in A)P(Y\in B)$。
5. 熵 $H(X)=-\sum p\log_2 p$ 与最大熵（HW6 P3，知道概念与"均匀分布熵最大"即可）。
6. 例题：2025 Q3（Alice/Bob 抛硬币，对称性论证）、Q6(b)(c)（Poisson 近似与生日问题三人同天）作为本章例题；作业原题 HW5 P1–P6 精选、HW6 P1/P2/P3。
7. 图：`pmf_bar`、`binom_pmf`、`cdf_step`、`hgeom_vs_binom`。

### ch3 第 4 章 期望、方差与指示变量（L4；HW6 P4/P5、HW7）
1. 期望定义与 LOTUS（无意识统计学家）、线性性 ★★（不需要独立）。
2. 方差、标准差、$\operatorname{Var}(X)=E[X^2]-(E[X])^2$、$\operatorname{Var}(aX+b)$、和/差的方差（独立时相加）★。
3. **指示变量法** ★★：$I_A$、基本桥 $E[I_A]=P(A)$、把"计数变量"写成指示变量之和；容斥的期望证明。
4. 常见分布均值方差：Binomial、Hypergeometric、Geometric ★（无记忆性）、Negative Binomial ★、Poisson ★（$Pois(\lambda)\approx Bin(n,\lambda/n)$、独立 Poisson 相加）。
5. 条件期望入门与首步分析（可选，够用即可）。
6. 期望技巧：尾和公式 $E[X]=\sum_{k\ge1}P(X\ge k)$、对称性、coupon collector。
7. 例题：2025 Q5（几何分布 min/max）、Q7（Poisson 估计量的偏差）、Q8（超几何的配对与方差）作为本章例题；作业原题 HW7 P1–P5、HW6 P4/P5。
8. 图：`indicator_bridge`、`variance_two_pmfs`、`geom_memoryless`、`poisson_pmf`、`coupon_collector`。

### ch4 第 5 章 2025 期中真题全解（8 题）
- 从 `概率论和统计/2025_SI140A_Midterm.pdf` 第 3–10 页（渲染成图读）逐题抄题 + 写完整英文解答 + 中文思路提示 + 考点标签（指向前面章节）。
- 每题格式：`#ex("2025 Qk（分值）")[ 题面（英文原文，可省略号缩写）+ #cn[考点与思路] + #eng[完整解答] + #cn[易错点] ]`
- 8 题的主题（供对照）：
  1. 对称差 $P(A\triangle B)$（10 分）
  2. 100 枚硬币、可能有双头币，抛 7 次全正面（10 分）：后验概率
  3. Alice $Bin(n,1/2)$ vs Bob $Bin(n+1,1/2)$：$P(X<Y)$（15 分）
  4. 赌徒每局赢 1 元概率 1/3，赢到领先 2 元即停，起始 100 万：证明 P(达到领先 2 元) < 1/4（10 分）
  5. 独立几何 $X\sim Geom(p)$、$Y\sim Geom(q)$：$P(X=Y)$、$E[\min]$、$E[\max]$（15 分）
  6. (a) 有界非负整值 $W$，$E[\binom{W}{k}]\approx\lambda^k/k!$ $\Rightarrow$ $P(W=k)\approx e^{-\lambda}\lambda^k/k!$；(b) $r$ 种结果、$X$=出现 $\ge m$ 次的结果数，求近似分布；(c) 生日问题：三人同生日概率 $=1/2$ 求 $n$（15 分）
  7. $X\sim Pois(\lambda)$，$\theta=e^{-3\lambda}$：(a) $T=e^{-3X}$ 的偏差；(b) 证明 $g(X)=(-2)^X$ 无偏（10 分）
  8. $w$ 教授 $b$ 学生随机选 $n$ 人，$X$ 为教授数（超几何）：(a) 教授-学生配对数期望；(b) 求 $\operatorname{Var}(X)$（15 分）
- 每章末给"这 8 题告诉我们什么"总结表（题型 ↔ 对应章节 ↔ 作业原题）。

### ch5 第 6 章 公式速查卡 + 英文答题句式手册
- 6.1 事件与概率公理（含容斥、Bonferroni、Boole）
- 6.2 计数四象限表 + 常用组合恒等式
- 6.3 条件概率 / LOTP / Bayes（两个版本的写法）
- 6.4 独立性判据清单（含两两 vs 相互、条件独立）
- 6.5 常见分布表（PMF、均值、方差、故事、什么时候用）——**对齐真题卷最后一页的公式表**，但补一列"考法"
- 6.6 期望方差公式表（线性性、LOTUS、$E[X^2]$、和方差、指示变量）
- 6.7 英文答题句式 20 条（`#phrase[...]`）：开场、设变量、用 LOTP、用 Bayes、用独立性、用指示变量、用线性性、收尾
- 6.8 考场 10 条（先判题型→写英文设定→分步给分）

### ch6 第 7 章 自测卷 A：2024 Fall 期中
- 从 `2024_SI140A_Midterm.pdf`（扫描件，渲染 p2–p10 看图）**完整抄题**（英文原文）+ 每题给**完整英文解答**（放在卷末"答案与详解"）。
- 结构：7.1 试卷（8 题，100 分）→ 7.2 答案速查表 → 7.3 详细解答 → 7.4 自评表。

### ch7 第 8 章 自测卷 B：2023 Spring 期中（lead 自己写）
- 同上；题目有文字层可直接用，Q4 需要画可靠性框图（用 fig `exam_reliability`）。

## 9. 图清单（`fig/` 下，占位已生成；真图由 fig-artist 统一画）

| 图名 | 内容 |
|---|---|
| venn_axioms | 两个交叠圆的 Venn 图，标 $A$、$B$、$A\cap B$、$A^c$，阴影标 $A\cup B$ |
| counting_tree | "有序/无序 × 有放回/无放回"四象限示意（2×2 网格 + 每格公式） |
| birthday_curve | 生日问题：$P(\ge2$ 人同生日$)$ 随 $n$ 变化曲线，标 $n=23$ 约 0.5、$n=365$ 附近 |
| tree_lotp | 两阶段树图：第一层 $B_1,B_2,B_3$，第二层 $A$，标条件概率，用于 LOTP/Bayes |
| independence_disjoint | 左右两图：$A,B$ 互斥（不相交）vs 独立（交叠且 $P(A\cap B)=P(A)P(B)$） |
| bayes_tree | Bayes 树图：先验 → 观测 → 后验方向箭头，标 $P(B_i)$、$P(A\mid B_i)$、$P(B_i\mid A)$ |
| monty_hall | Monty Hall 三扇门 + 主持人开门分支树（含"换门/不换"结局） |
| pmf_bar | 一般离散 PMF 柱状图（概率柱，和为 1） |
| binom_pmf | Bin(n=10,p=0.3) 的 PMF 柱状图 |
| cdf_step | 离散型 CDF 阶梯图（与 PMF 对照） |
| hgeom_vs_binom | 有放回 vs 无放回：Bin 与 HGeom 的 PMF 对比（n=10, p=0.4） |
| indicator_bridge | 指示变量与基本桥：事件 $A$、$I_A$ 取值 1/0、$E[I_A]=P(A)$ 三段示意 |
| variance_two_pmfs | 两个同均值不同方差的 PMF 柱状图（窄 vs 宽） |
| geom_memoryless | 几何分布无记忆性：条件概率图（左：整体，右：从 $k$ 之后开始） |
| poisson_pmf | Pois(λ=3) 的 PMF 柱状图 |
| coupon_collector | 集齐 $n$ 种卡片的期望抽数 $nH_n$ 随 $n$ 曲线 |
| pattern_hh | "首次出现 HH" 的状态图（状态：无 H / 有 H / 完成，含自环与箭头概率） |
| exam_reliability | 2023 真题 Q4 的可靠性框图：A 到 B 的三子系统并联/串联示意（5 个元件） |

## 10. 交付自查清单

- [ ] 单章 `typst compile` 0 error 0 warning；导出 PNG 逐页看过：无溢出、无孤行、公式不超宽、表格不挤、图题与图分离。
- [ ] 每个专业术语第一次出现有 `#term(...)` 英文标注；每道例题有 `#eng[...]` 英文解答。
- [ ] 标了 `#hwtag(n)` 的作业原题，题面与解答完整、答案自己验算过。
- [ ] 章末有英文术语表 + 自测清单 `#chk[...]`。
- [ ] 没有"显然/易得"，没有整段照抄讲义英文原句（题面除外）。
- [ ] 删掉自己产生的 `/tmp` 临时文件；只改自己那个 `chN.typ`（`fig/`、`template.typ`、`main.typ`、`preview.typ` 不要动）。
