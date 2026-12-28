---
layout: default
title: Home
permalink: /index.html
last_updated_files:
  - _includes/sections/index.html
  - _includes/sections/teaching.html
  - _includes/sections/research.html
  - _includes/sections/service.html
  - _data/eysa.yml
  - _data/navigation.yml
  - _data/courses.yml
  - _data/advising.yml
  - _data/publications.yml
  - _data/committees.yml
---

<div class="welcome-marquee" tabindex="0">
  <span class="rainbow">{% include rainbow.html text="Welcome to my Academic Website!" %}</span>
  <span class="ghost-message">{% include rainbow.html text="Happy Halloween!" %}</span>
</div>

<section class="home-section" id="index" aria-label="About">
  {% include sections/index.html %}
</section>

<section class="home-section" id="teaching" aria-label="Teaching/Advising">
  {% include sections/teaching.html %}
</section>

<section class="home-section" id="research" aria-label="Research">
  {% include sections/research.html %}
</section>

<section class="home-section" id="service" aria-label="Service">
  {% include sections/service.html %}
</section>

<div class="container d-flex align-items-baseline mb-4">
  {% include last_updated.html id="homepage-last-updated" spacing="mb-0" %}
  <a class="ml-auto pl-2 text-nowrap" href="#top">Back to top</a>
</div>
