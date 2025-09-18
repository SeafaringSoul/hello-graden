---
layout: page
title: 所有笔记
permalink: /notes/
---

<section class="notes-hero">
  <h1>所有笔记</h1>
  <p class="subtitle">按更新时间倒序浏览</p>
  <div class="notes-actions">
    <a class="category-chip" href="{{ site.baseurl }}/categories/">查看分类</a>
  </div>
  
</section>

{% assign recent_notes = site.notes | sort: "last_modified_at_timestamp" | reverse %}

<section class="all-notes-grid">
  {% for note in recent_notes %}
  <a href="{{ site.baseurl }}{{ note.url }}" class="note-card">
    <div class="note-card-head">
      <h3 class="note-card-title">{{ note.title }}</h3>
      <time class="note-card-date">{{ note.last_modified_at | date: "%Y-%m-%d" }}</time>
    </div>
    {% if note.excerpt %}
    <p class="note-card-excerpt">{{ note.excerpt | strip_html | truncate: 120 }}</p>
    {% endif %}
    {% if note.categories and note.categories.size > 0 %}
    <div class="note-card-tags">
      {% for cat in note.categories %}
      <span class="tag">{{ cat }}</span>
      {% endfor %}
    </div>
    {% endif %}
  </a>
  {% endfor %}
</section>
