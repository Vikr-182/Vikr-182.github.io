---
layout: default
permalink: /blog/
title: blog
nav: true
nav_order: 4
---

<!-- Laid out like the blog page of the previous (academicpages) site: posts grouped by year. -->
<div class="post blog-archive">
  {% assign posts = site.posts %}
  {% if posts.size == 0 %}
    <p class="blog-empty">No posts yet.</p>
  {% else %}
    {% assign written_year = '' %}
    {% for post in posts %}
      {% assign year = post.date | date: '%Y' %}
      {% if year != written_year %}
        <h2 class="blog-year" id="{{ year }}">{{ year }}</h2>
        {% assign written_year = year %}
      {% endif %}
      {% assign read_time = post.content | strip_html | number_of_words | divided_by: 180 %}
      {% if post.redirect contains '://' %}
        {% assign post_link = post.redirect %}
      {% elsif post.redirect %}
        {% assign post_link = post.redirect | relative_url %}
      {% else %}
        {% assign post_link = post.url | relative_url %}
      {% endif %}
      <article class="blog-item">
        <h3 class="blog-title"><a href="{{ post_link }}">{{ post.title }}</a></h3>
        <p class="blog-readtime">
          {% if read_time < 1 %}less than 1 minute read{% else %}{{ read_time }} minute read{% endif %}
        </p>
        {% if post.description %}<p class="blog-excerpt">{{ post.description }}</p>{% endif %}
        <p class="blog-date">
          <i class="fa-solid fa-calendar fa-sm"></i> <strong>Published:</strong> {{ post.date | date: '%B %-d, %Y' }}
        </p>
      </article>
    {% endfor %}
  {% endif %}
</div>
