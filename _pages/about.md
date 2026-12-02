---
layout: about
title: about
permalink: "/"
subtitle: Doctoral Researcher · <a href="https://www.helsinki.fi/en">University of
  Helsinki</a>
profile:
  align: right
  image: qinhan-hou.jpg
  image_circular: false
# Selected papers and contact links are placed in the page body below,
# so they follow the order in DESIGN.md.
selected_papers: false
social: false
# Lets readers enlarge the selected-paper figures.
images:
  medium_zoom: true
announcements:
  enabled: false
latest_posts:
  enabled: false
---


I’m **Qinhan Hou**, a doctoral researcher at the University of Helsinki. My interest is in the hidden mechanisms of machine learning models: what actually happens inside a model, and why it ends up behaving the way it does.

For graph models, that means asking how information travels through a graph. With **graph neural networks, Graph ODEs, and Graph Transformers**, I look at when passing information farther helps, when useful differences between nodes quietly disappear, and how a model can adapt its connections to the task. More recently, I’ve brought the same kind of question to **language models**: when a problem has many correct answers, what makes a model settle on the same one again and again? In both cases, I like moving between theory and careful experiments to find out.

Before Helsinki, I worked with **Jürgen Schmidhuber’s group at the Swiss AI Lab IDSIA**, developing machine learning methods for EMG-based silent speech interfaces. At **Uppsala University’s Deindl Lab**, I worked on computational tools for single-molecule biophysics. These experiences keep me curious about the meeting point of learning methods and biological data.

I hold an MSc in Computer Science from Uppsala University and a BEng in Software Engineering from Tianjin University. Away from my day-to-day research, I enjoy learning with others through summer schools, teaching, and collaborative projects.

## research

- **Graph learning.** How does information move through a graph model, and what does the graph’s structure let it learn? In our [Graph ODE work]({{ '/publication/hysteretic-graph-odes/' | relative_url }}), we study why continuous-depth models lose useful differences between nodes, and let the graph topology evolve along with its features. I also explore [Graph Transformer training](https://arxiv.org/abs/2604.22413) that adapts to the distances at which a task’s useful information lives, and how [local motifs and mixed-frequency dynamics]({{ '/publication/heterophily-graph-level-tasks/' | relative_url }}) shape graph-level prediction, including molecular property prediction.
- **Reasoning in language models.** When a problem has many correct answers, why does a model keep giving the same one? In [recent work]({{ '/publication/many-solutions-one-answer/' | relative_url }}), we trace these default answers to the order in which a model searches for a solution, and find that randomising that order broadens the answers it gives on puzzle tasks.
- **Learning from biological signals.** My earlier work spans self-supervised learning for silent speech and computational analysis of single-molecule dynamics. I’m interested in bringing these biological questions into conversation with graph learning.
{: .research-list}

## learning and sharing

A few recent stops along the way:

{% assign recent_activities = site.data.activities | sort: 'date' | reverse %}
<ul class="recent-activities">
{% for activity in recent_activities limit:3 %}
  <li><span class="activity-date">{{ activity.date | date: '%b %Y' }}</span><div><a href="{{ '/activities/' | relative_url }}#{{ activity.id }}">{{ activity.short_title }}</a><p>{{ activity.highlight }}</p></div></li>
{% endfor %}
</ul>

[More from these events]({{ '/activities/' | relative_url }}) · [Teaching & supervision]({{ '/teaching/' | relative_url }}) · [CV]({{ '/cv/' | relative_url }})

## selected publications

{% include selected_papers.liquid %}

[All publications]({{ '/publications/' | relative_url }}) · [Google Scholar](https://scholar.google.com/citations?user={{ site.data.socials.scholar_userid }}&hl=en)

## contact

<p class="contact-note">{{ site.contact_note }}</p>
{% include contact-links.liquid %}
