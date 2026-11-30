---
layout: default
title: Yolanda Zhou - Coursework
permalink: /coursework/
---
<div class="coursework-page">
  <div class="coursework-heading">
    <p class="coursework-eyebrow">Learning through building</p>
    <h1>Coursework</h1>
    <p>Selected course projects, from the first design brief to prototypes, testing, and final reports.</p>
  </div>
  {% assign coursework = site.projects | where: 'coursework', true | sort: 'coursework_order' %}
  <div class="coursework-grid">
    {% for project in coursework %}
    <a class="coursework-tile" href="{{ project.url | relative_url }}">
      {% assign tile_image = project.coursework_image | default: project.image %}
      {% if tile_image %}<img src="{{ tile_image | relative_url }}" alt="{{ project.coursework_title | default: project.title | escape }}" loading="lazy">{% endif %}
      <div class="coursework-tile-content">
        {% if project.course %}<span class="coursework-course">{{ project.course }}</span>{% endif %}
        <h2>{{ project.coursework_title | default: project.title }}</h2>
        <p>{{ project.coursework_summary | default: project.description }}</p>
        <span class="coursework-read">View project <i class="bi bi-arrow-up-right" aria-hidden="true"></i></span>
      </div>
    </a>
    {% else %}
    <p>Course projects will be added here soon.</p>
    {% endfor %}
  </div>
</div>
