# Seedling Growth Analysis

本项目分析了 control（正常对照）、fertilizer（促生长处理）、low_light（弱光照）三种处理条件下，幼苗在株高、叶片数、叶绿素指数三项指标上的表现差异。

## 数据背景

某实验室对幼苗进行了三种处理条件的对比实验，共记录 75 株幼苗数据，每组 25 株，测量指标包括株高（height_cm）、叶片数（leaf_count）、叶绿素指数（chlorophyll_index）。

## 分析流程

1. **数据探索**：查看数据结构、识别缺失值与组间差异
2. **数据清洗**：对存在缺失值的 `height_cm` 和 `chlorophyll_index` 两列，按处理组分别用组内均值填补
3. **分组分析**：按处理组统计各项指标均值，比较组间差异

## 关键结论

fertilizer 处理组在株高、叶片数、叶绿素指数三项指标上均高于 control 组，说明该促生长处理确实能提升植株的生长表现；而 low_light 处理组三项指标均低于 control 组，说明光照不足会全方位抑制植株的生长与光合能力。这两组独立的对比结果趋势一致，增强了结论的可信度。

## 如何运行这个项目

1. 安装依赖包：
```r
   install.packages("dplyr")
```
2. 打开 `seedling-growth-analysis.Rproj`
3. 运行 `script/analysis.R`