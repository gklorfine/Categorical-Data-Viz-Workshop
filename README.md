# Visualizing Categorical Data in R <img src="images/logo.png" align="right" width="200px" /><br><sub>A <a href="https://qm.info.yorku.ca/qmws/">QMWS</a> Workshop</sub>

**Gavin Klorfine** ([@gklorfine](https://github.com/gklorfine))<br>
Graduate&nbsp;Student · Department&nbsp;of&nbsp;Psychology · York&nbsp;University<br>
[gklorfin@yorku.ca](mailto:gklorfin@yorku.ca) · [gavinklorfine.com](https://gavinklorfine.com)

[![Slides (PDF)](https://img.shields.io/badge/Slides-PDF-102957?style=for-the-badge&labelColor=102957&color=1746AB)](slides.pdf) &nbsp; [![Assignment (PDF)](https://img.shields.io/badge/Assignment-PDF-102957?style=for-the-badge&labelColor=102957&color=1746AB)](assignment.pdf)

**Current Session:** Winter 2027 · Dates TBA · Online (Zoom)

You were likely taught plenty of ways to visualize data with continuous variables as the focus: boxplots, histograms, scatter plots, etc. So what do you do when the variables of focus are categorical?

This workshop provides the answer, beginning with spine plots and mosaic displays, which draw tiles with area proportional to cell frequencies. Shading each tile by its residual then reveals which cells drive the association. With three or more variables, the same shading helps show which variables are associated ("cleaning the mosaic"). Next, we use fourfold displays to visualize sample odds ratios in 2 × 2 tables, seeing how patterns change, or even reverse, across subgroups. Finally, we cover some easy-to-make, insightful plots for logistic regression.

Plots will be made in R using the ggplot2, ggmosaic2, ggfourfold, and vcdExtra packages. The latter three are co-authored by the instructor. Though from separate packages, each plot is based on ggplot2, making all figures easy to customize and drop into a paper.

Participants should have basic R skills (e.g., installing and loading packages, working with data frames, formula notation), be familiar with the chi-square test of independence, and know how to calculate odds. Experience with ggplot2, loglinear models, odds ratios, and logistic regression is helpful but not required; brief reviews are included.

## Resources

- Friendly & Meyer (2016), [_Discrete Data Analysis with R: Visualization and Modeling Techniques for Categorical and Count Data_](https://www.taylorfrancis.com/books/mono/10.1201/b19022/discrete-data-analysis-michael-friendly-david-meyer).
- Michael Friendly's [list of resources](https://friendly.github.io/psy6136/resources.html) for his graduate-level course, [_Categorical Data Analysis_](https://friendly.github.io/psy6136/).
- Posit's [_Data Visualization with ggplot2_ cheat sheet](https://rstudio.github.io/cheatsheets/html/data-visualization.html) ([PDF](https://rstudio.github.io/cheatsheets/data-visualization.pdf)).

### Package Documentation

#### Packages of Focus

| | Package | Documentation |
|:-:|:--|:--|
| <img src="images/hex/ggplot2.png" width="70px" /> | `ggplot2` | <https://ggplot2.tidyverse.org> |
| <img src="images/hex/vcdExtra.png" width="70px" /> | `vcdExtra` | <https://friendly.github.io/vcdExtra/> |
| <img src="images/hex/ggmosaic2.png" width="70px" /> | `ggmosaic2` | <https://friendly.github.io/ggmosaic2/> |
| <img src="images/hex/ggfourfold.png" width="70px" /> | `ggfourfold` | <https://gavinklorfine.com/ggfourfold/> |

#### Other Packages

| Package | Documentation |
|:--|:--|
| `patchwork` | <https://patchwork.data-imaginist.com> |
| `dplyr` | <https://dplyr.tidyverse.org> |
| `tidyr` | <https://tidyr.tidyverse.org> |

## References

**Packages**

- Friendly, M., & Klorfine, G. (2026). _vcdExtra: 'vcd' extensions and additions_ (Version 0.9.9) [R package]. <https://CRAN.R-project.org/package=vcdExtra>
- Friendly, M., Klorfine, G., Jeppson, H., Hofmann, H., & Cook, D. (2026). _ggmosaic2: Mosaic plots in the 'ggplot2' framework, extended_ (Version 0.5.1) [R package]. <https://CRAN.R-project.org/package=ggmosaic2>
- Klorfine, G., & Friendly, M. (2026). _ggfourfold: Fourfold displays for 'ggplot2'_ (Version 0.2.0) [R package]. <https://CRAN.R-project.org/package=ggfourfold>
- Wickham, H. (2016). _ggplot2: Elegant graphics for data analysis_ (2nd ed.). Springer. <https://doi.org/10.1007/978-3-319-24277-4>

**Mosaic displays**

- Friendly, M. (1994b). Mosaic displays for multi-way contingency tables. _Journal of the American Statistical Association, 89_(425), 190–200. <https://doi.org/10.1080/01621459.1994.10476460>
- Friendly, M. (1995). Conceptual and visual models for categorical data. _The American Statistician, 49_(2), 153–160. <https://doi.org/10.1080/00031305.1995.10476134>
- Friendly, M. (1999). Extending mosaic displays: Marginal, conditional, and partial views of categorical data. _Journal of Computational and Graphical Statistics, 8_(3), 373–395. <https://doi.org/10.1080/10618600.1999.10474820>
- Jeppson, H., & Hofmann, H. (2023). Generalized mosaic plots in the ggplot2 framework. _The R Journal, 14_(4), 50–78. <https://doi.org/10.32614/RJ-2023-013>

**Residual-based shading**

- Zeileis, A., Meyer, D., & Hornik, K. (2007). Residual-based shadings for visualizing (conditional) independence. _Journal of Computational and Graphical Statistics, 16_(3), 507–525. <https://doi.org/10.1198/106186007X237856>

**Fourfold displays**

- Friendly, M. (1994a). _A fourfold display for 2 by 2 by k tables_ (Technical Report No. 217). York University, Psychology Department. <https://friendly.github.io/papers/4fold/4fold.pdf>
- Friendly, M., & Meyer, D. (2016). _Discrete data analysis with R: Visualization and modeling techniques for categorical and count data_. Chapman & Hall/CRC. <https://doi.org/10.1201/b19022> (see Section 4.4)

## License

Unless otherwise noted, slides, documentation, and other educational materials are licensed under [CC BY 4.0](LICENSE-CC-BY-4.0). R code is licensed under [GPL ≥ 2.0](LICENSE-GPL-2.0), and third-party materials retain their respective licenses.