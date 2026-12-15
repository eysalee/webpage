---
layout: default
title: Doodles
permalink: /doodles/
---

<div class="container mt-3 mb-5">
  <h1 class="h2 doodles-heading">Doodles</h1>
  <p>Cryptography through comics and jokes.</p>

  {% assign posts = site.doodles | sort: 'date' | reverse %}
  {% assign years = posts | group_by_exp: 'post', 'post.date | date: "%Y"' %}
  {% for year in years %}
  <section class="mt-4" aria-labelledby="doodles-{{ year.name }}">
    <h2 id="doodles-{{ year.name }}" class="h5">{{ year.name }}</h2>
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
  </section>
  {% endfor %}
</div>
