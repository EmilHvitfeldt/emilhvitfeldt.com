---
title: Slidecraft with quarto
date: "2023-11-27"
country: United States
remote: true
description: |
  Making beautiful slides with quarto and revealjs
slides: https://emilhvitfeldt.github.io/talk-slc-slidecraft/
github: https://github.com/EmilHvitfeldt/talk-slc-slidecraft
video: https://www.youtube.com/watch?v=1eMv1EEDUqk
toggle:
  slides: true
  github: true
  video: true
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

        
This was an invited talk given at [R User Group at Salt Lake City](https://www.meetup.com/slc-rug/) given remotely
