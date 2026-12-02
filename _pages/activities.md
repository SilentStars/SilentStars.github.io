---
layout: page
title: activities
permalink: "/activities/"
description: Summer schools, conversations, and places where I’ve shared my work.
nav: true
nav_order: 2
---


From a bioinformatics course in Copenhagen to a group project in London and a poster in Madrid, here are a few places I’ve been learning and sharing ideas.

{% comment %}
Keep this block unindented: Markdown treats lines indented by four spaces as code,
which previously printed the year headings as literal "<h2>2026</h2>".
{% endcomment %}
{% assign activities_by_year = site.data.activities | sort: 'date' | reverse | group_by_exp: 'activity', "activity.date | date: '%Y'" %}
<div class="activity-timeline">
{% for year in activities_by_year %}
<section class="activity-year" aria-labelledby="year-{{ year.name }}">
<h2 class="activity-year-label" id="year-{{ year.name }}">{{ year.name }}</h2>
<div class="activity-year-entries">
{% for activity in year.items %}{% include activity-entry.liquid activity=activity %}{% endfor %}
</div>
</section>
{% endfor %}
</div>

## behind the scenes

I’ve also helped with local organising for **ISBRA 2025 in Helsinki** and **ICANN in Lugano (2023–2024)**. I review for machine learning conferences and biomedical journals, including NeurIPS 2025, ICML 2026, and NeurIPS 2026, and received **Gold Reviewer recognition at ICML 2026**.
