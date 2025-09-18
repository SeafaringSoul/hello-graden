---
layout: page
title: 文章分类
permalink: /categories/
---

<section class="categories-hero">
  <h1>分类目录</h1>
  <p class="subtitle">按主题探索我的数字花园</p>
</section>

{% assign all_categories = site.categories %}

<section class="category-cloud">
  {% for category in all_categories %}
    {% assign category_name = category | first %}
    {% assign posts_in_category = site.categories[category_name] %}
    <a class="category-chip" href="#{{ category_name | slugize }}">
      <span class="name">{{ category_name }}</span>
      <span class="count">{{ posts_in_category | size }}</span>
    </a>
  {% endfor %}
  {% if all_categories == empty %}
    <p class="empty-hint">暂无分类</p>
  {% endif %}
</section>

<section class="categories-list">
{% for category in all_categories %}
  {% assign category_name = category | first %}
  {% assign posts_in_category = site.categories[category_name] %}
  <div class="category-section">
    <h2 id="{{ category_name | slugize }}" class="category-title">
      {{ category_name }}
      <span class="badge">{{ posts_in_category | size }}</span>
    </h2>

    <div class="category-grid">
      {% for post in posts_in_category %}
      <a class="category-card" href="{{ site.baseurl }}{{ post.url }}">
        <div class="card-head">
          <h3 class="card-title">{{ post.title }}</h3>
          {% if post.last_modified_at %}
            <time class="card-date">{{ post.last_modified_at | date: "%Y-%m-%d" }}</time>
          {% else %}
            <time class="card-date">{{ post.date | date: "%Y-%m-%d" }}</time>
          {% endif %}
        </div>
        {% if post.excerpt %}
          <p class="card-excerpt">{{ post.excerpt | strip_html | truncate: 120 }}</p>
        {% endif %}
      </a>
      {% endfor %}
    </div>

    <div class="back-to-top"><a href="#top">返回顶部 ↑</a></div>

  </div>
{% endfor %}
</section>
