---
layout: page
title: "Many Solutions, One Answer: Search Order Shapes the Default Solutions of Language Models"
permalink: "/publication/many-solutions-one-answer/"
description: Language models tend to give the same answer when a problem has many correct ones. This work traces that default to the order in which a model searches.
---



**Qinhan Hou**, Jing Tang

**Preprint · arXiv, November 2026**

[arXiv](https://arxiv.org/abs/2611.25916) · [PDF](https://arxiv.org/pdf/2611.25916) · [BibTeX](/files/hou2026many.bib)

## About this work

Language models homogenise their answers: when a problem has several correct solutions, repeated samples keep returning the same one. Whether the other solutions are lost or merely not preferred decides whether this collapse can be undone.

We study six open-weight models on symbolic puzzles, ZebraLogic variants, and three public planning tasks, all with known solution sets. On every task a model completed, its samples concentrate on one default solution far beyond uniform sampling, and on both puzzle tasks all 15 pairs of models share defaults. When clues single out a rarely sampled solution, models usually produce it.

On held-out symbolic puzzles, with predictions fixed in advance, a search that first fills the entity with the fewest candidates matches the models’ answers more often than name order does, in all six models. Randomising the presentation or search order broadens valid answers on both puzzle tasks by 11 to 49 percentage points, more than simply asking for a random choice. The order behind a default is task-specific: on calendar planning it is the earliest available time, and shuffling does not broaden answers.

## Details

35 pages, 8 figures and 14 tables · Computation and Language (cs.CL); Artificial Intelligence (cs.AI) · Version 2, 26 November 2026.
