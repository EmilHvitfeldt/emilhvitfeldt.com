---
title: mlfeatures
date: "2026-12-04"
description: |
  Declare, estimate, and apply feature-engineering pipelines in Python
categories:
  - Python Packages
---

<div class="project-buttons">
<a href="https://tidymodels.github.io/mlfeatures/">
  {{< fa door-open >}} Website
</a>
<a href="https://github.com/tidymodels/mlfeatures">
  {{< fa brands github >}} github
</a>
<a href="https://pypi.org/project/mlfeatures/">
  {{< fa brands python >}} PyPI
</a>
</div>
<br>

mlfeatures is a Python framework for feature engineering, and a port of the R package [recipes](https://recipes.tidymodels.org/). You specify a recipe once as a sequence of steps over selected columns, fit it on training data so that no statistics leak from the test data, and then apply it identically to training, testing, or new data.

Install it with `pip install mlfeatures`.
