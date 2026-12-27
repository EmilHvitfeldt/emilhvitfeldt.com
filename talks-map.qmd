---
pagetitle: Emil Hvitfeldt - Talks map
title: Where I have given talks
listing:
  contents: talk
  template: talks-map-data.ejs
  sort: "date desc"
  page-size: 1000
---

<div id="talks-map-summary"></div>
<div id="talks-map-legend">
<span><i class="swatch inperson"></i>In person</span>
<span><i class="swatch remote"></i>Remote only</span>
</div>
<div id="talks-map"></div>

<style>
#talks-map { width: 100%; position: relative; }
#talks-map svg { width: 100%; height: auto; display: block; }
#talks-map .country { fill: #d5dbd6; stroke: #fff; stroke-width: 0.5; }
#talks-map .country.inperson, .swatch.inperson { fill: #4a7862; background: #4a7862; }
#talks-map .country.remote, .swatch.remote { fill: #9dbcaa; background: #9dbcaa; }
#talks-map-legend { display: flex; gap: 1.25rem; margin-bottom: 0.5rem; font-size: 0.9rem; }
.swatch { display: inline-block; width: 0.9rem; height: 0.9rem; border-radius: 2px; margin-right: 0.35rem; vertical-align: -0.1rem; }
#talks-map-summary { margin-bottom: 1rem; font-size: 1.1rem; }
</style>

<script src="assets/talks-map/d3-array.min.js"></script>
<script src="assets/talks-map/d3-geo.min.js"></script>
<script src="assets/talks-map/topojson-client.min.js"></script>

<script>
document.addEventListener("DOMContentLoaded", async () => {
  // Names in the front matter -> names used by world-atlas
  const alias = {
    "United States": "United States of America",
    "USA": "United States of America",
    "UK": "United Kingdom",
    "Czech Republic": "Czechia",
    "Bosnia and Herzegovina": "Bosnia and Herz.",
    "Dominican Republic": "Dominican Rep.",
    "South Korea": "South Korea",
    "Ivory Coast": "Côte d'Ivoire"
  };
  const canon = (name) => alias[name] || name;

  // Group talks by country
  const byCountry = new Map();
  document.querySelectorAll("#talks-data li").forEach((li) => {
    const c = canon(li.dataset.country);
    if (!byCountry.has(c)) byCountry.set(c, []);
    byCountry.get(c).push({ remote: li.dataset.remote === "true" });
  });

  const world = await (await fetch("assets/talks-map/countries-110m.json")).json();
  const countries = topojson.feature(world, world.objects.countries).features;

  const width = 960, height = 500;
  const projection = d3.geoNaturalEarth1().fitSize([width, height], { type: "Sphere" });
  const path = d3.geoPath(projection);

  const ns = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", `0 0 ${width} ${height}`);
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "World map of countries where Emil has given talks");

  const known = new Set(countries.map((f) => f.properties.name));

  for (const f of countries) {
    const p = document.createElementNS(ns, "path");
    p.setAttribute("d", path(f));
    p.setAttribute("class", "country");
    const talks = byCountry.get(f.properties.name);
    if (talks) {
      p.classList.add("visited", talks.some((t) => !t.remote) ? "inperson" : "remote");
    }
    svg.appendChild(p);
  }
  document.getElementById("talks-map").appendChild(svg);

  // Warn about names that did not match any country on the map
  const missing = [...byCountry.keys()].filter((c) => !known.has(c));
  if (missing.length) console.warn("Unmatched countries in talk front matter:", missing);

  // Summary line
  const nTalks = [...byCountry.values()].reduce((s, t) => s + t.length, 0);
  document.getElementById("talks-map-summary").textContent =
    `${byCountry.size} ${byCountry.size === 1 ? "country" : "countries"}, ${nTalks} talks`;

});
</script>
