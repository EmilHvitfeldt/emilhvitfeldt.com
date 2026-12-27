---
title: Creating and Styling PPTX Slides with {rmarkdown}
date: "2021-08-27"
country: United States
remote: true
description: |
  This talk shows how we can use the pptxtemplates package to automatically style powerpoints.
slides: https://rmedicine2021-pptxtemplate.netlify.app/
github: https://github.com/EmilHvitfeldt/talks/tree/master/Rmedicine2021-pptxtemplate
toggle:
  slides: true
  github: true
  video: false
categories:
  - talk
image: "featured.webp"
---

::: {.content-hidden unless-meta="toggle.slides"}
```{=html}
<a href={{< meta slides >}} class="listing-slides btn-links">{{< fa door-open >}}Slides<a>
```
:::

::: {.content-hidden unless-meta="toggle.video"}
```{=html}
<a href={{< meta video >}} class="listing-video btn-links">{{< fa play-circle >}}Video<a>
```
:::

::: {.content-hidden unless-meta="toggle.github"}
```{=html}
<a href={{< meta github >}} class="listing-github btn-links">{{< fa brands github >}}Github<a>
```
:::

::: {.content-hidden unless-meta="toggle.slides"}
```{=html}
<iframe class="slide-deck" src={{< meta slides >}}></iframe>
```
:::


Submitted talk at R/Medicine

The goal of pptxtemplates is to provide rmarkdown templates for powerpoint presentatations that include reference document for styling. This talk shows how we can use this package to automatically style powerpoints.
