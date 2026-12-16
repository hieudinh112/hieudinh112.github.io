---
layout: archive
title: Quantum chemistry for the solid state
permalink: /
author_profile: true
---

<div id="about"></div>

I’m a Ph.D. student in Chemistry and Chemical Biology at Harvard University, working with [Prof. Joonho Lee](https://joonholeegroup.com/). I develop efficient electronic structure methods to understand molecules and materials in the condensed phase.

I’m interested in how physical theory, numerical algorithms, and scientific software can make new questions about materials practical to explore. Before joining the Lee Group in December 2022, I earned my B.S. at MIT, where I worked with Prof. Yogesh Surendranath on electrochemical systems.

## Research {#research}

My work focuses on periodic exact exchange, Coulomb and integral algorithms, and correlated materials. <a data-section-page="research" href="{{ '/research/' | relative_url }}">Explore my research</a>.

## Recent publications {#publications}

{% assign papers = site.publications | sort: 'position' %}
<ul class="recent-papers">
{% for paper in papers limit:3 %}
  <li><a href="{{ paper.url | relative_url }}">{{ paper.title | escape }}</a><br>
    <span>{{ paper.venue | escape }}</span></li>
{% endfor %}
</ul>

<p><a data-section-page="publications" href="{{ '/publications/' | relative_url }}">View all publications</a></p>

## Contact {#contact}

For research collaborations and questions about my work, email [{{ site.author.email }}](mailto:{{ site.author.email }}).
