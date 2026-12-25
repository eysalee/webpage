---
layout: default
title: Doodles
permalink: /doodles/
---

<div class="container mt-3 mb-5">
  <!-- <h1 class="h2 doodles-heading">crypto_doodles</h1> -->
  <h3>crypto_doodles: Cryptography through comics and jokes.</h3>

 
  <p><h5>About</h5> Back in 2019, I made a semi-anonymous Twitter account called crypto_doodles to post fun little cryptography-related jokes and comments. After leaving Twitter, I experimented with posting on different sites (WordPress, BlueSky, even Instagram...). At the end of 2026, I finally got around to making a dedicated space for doodles to my personal website.</p> 
  <p>Date for posts before the move to my personal website may be slightly off since I'm trying to estimate based on when they were posted or downloaded onto my computer.</p>
  <p>Please enjoy.</p>

  {% assign posts = site.doodles | sort: 'date' | reverse %}
  {% assign years = posts | group_by_exp: 'post', 'post.date | date: "%Y"' %}
  <nav class="d-flex flex-wrap align-items-baseline mt-3" aria-label="Jump to year">
    <h5 class="mr-3 mb-0">Jump to year</h5>
    {% for year in years %}
    <a class="mr-3 py-1" href="#doodles-{{ year.name }}">{{ year.name }} ({{ year.items | size }})</a>
    {% endfor %}
    <button type="button" id="random-doodle" class="btn btn-link ml-auto border-0 px-0 py-1" hidden>Give me a random doodle</button>
  </nav>

  {% for year in years %}
  <section class="mt-4" aria-labelledby="doodles-{{ year.name }}">
    <h3 id="doodles-{{ year.name }}" >{{ year.name }}</h3>
    <ul class="list-unstyled">
      {% for post in year.items %}
      <li class="doodles-archive-entry mb-3 p-3 border rounded {% cycle 'doodles-archive': 'doodles-archive-light', 'doodles-archive-blue' %}">
        <time class="text-dark small" datetime="{{ post.date | date: '%Y-%m-%d' }}">{{ post.date | date: '%B %-d, %Y' }}</time>
        <a class="d-block" href="{{ post.url | relative_url }}">
          <span>{{ post.title | escape }}</span>
          {% if post.images %}
          <span class="doodles-archive-images mt-2">
            {% for image in post.images %}
            <img src="{{ image | relative_url }}" alt="" loading="lazy" decoding="async">
            {% endfor %}
          </span>
          {% endif %}
        </a>
      </li>
      {% endfor %}
    </ul>
    <div class="text-right"><a class="ml-auto pl-2 text-nowrap" href="#top">Back to top</a></div>
  </section>
  {% endfor %}
</div>

<script>
  (() => {
    const links = document.querySelectorAll('.doodles-archive-entry > a');
    const button = document.getElementById('random-doodle');
    if (!links.length) return;
    button.hidden = false;
    button.addEventListener('click', () => {
      const index = Math.floor(Math.random() * links.length);
      window.location.assign(links[index].href);
    });
  })();
</script>
