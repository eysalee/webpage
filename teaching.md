---
layout: default
title: Teaching
permalink: teaching.html
last_updated_files:
  - _data/courses.yml
  - _data/advising.yml
---

<div class="container mt-3">
      <h2>Courses</h2>
      {% if site.data.courses.upcoming.semester %}
      <h5>Upcoming</h5>
      <ul>
        {% for offering in site.data.courses.upcoming.offerings %}
        <li>{{ site.data.courses.upcoming.semester }}: <a href="{{ offering.url }}">{{ offering.course_number }}</a> ({{ offering.title }})</li>
        {% endfor %}
      </ul>
      {% endif %}
      {% if site.data.courses.current %}
      <h5>Current</h5>
      <ul>
        {% for offering in site.data.courses.current.offerings %}
        <li>{{ site.data.courses.current.semester }}: <a href="{{ offering.url }}">{{ offering.course_number }}</a> ({{ offering.title }})</li>
        {% endfor %}
      </ul>
      {% endif %}
      <h5>Previous</h5>
      <ul>
        {% for offering in site.data.courses.previous %}
        <li>{{ offering.course_number }} ({{ offering.title }}): 
        {% for iter in offering.iterations %}
        {% unless forloop.first %}, {% endunless %}
        <a href="{{ iter.url }}">{{ iter.semester }}</a>
        {% endfor %}
        </li>
        {% endfor %}
        </ul>
    <!-- </div>
    <div class="container mt-3"> -->
      <br>
      <h2>Students</h2>
      I'm very happy to have had the opportunity to work with students on research projects while at Barnard. Students I've supervised include:
      <ul>
        <li>Undergraduate Students:
          <ul>
          {% for student in site.data.advising.undergrads %}
            <li>{{ student.name }} ({{ student.affiliation }}), 
              {% if student.start %}
              {{ student.start }} - {% if student.end %}{{ student.end }}{% else %}Present{% endif %}
              {% else %}
              {{ student.term }}
              {% endif %}
              {% if student.program %} ({{ student.program }}){% endif %}
            </li>
          {% endfor %}
          </ul>
        </li>
        <li>Master's Students:
          <ul>
          {% for student in site.data.advising.masters %}
            <li>{{ student.name }} ({{ student.affiliation }}), 
              {% if student.start %}
              {{ student.start }} - {% if student.end %}{{ student.end }}{% else %}Present{% endif %}
              {% else %}
              {{ student.term }}
              {% endif %}
              {% if student.program %} ({{ student.program }}){% endif %}
            </li>
          {% endfor %}
          </ul>
        </li>
      </ul>
      <!-- If you would like to work with me, please see this <a href="workwithme.html">page</a> for more information. -->
      {% include last_updated.html id="teaching-last-updated" spacing="mt-4" %}
  </div>
