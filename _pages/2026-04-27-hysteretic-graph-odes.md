---
layout: page
title: Mitigating Global Feature Collapse in Graph ODEs via Hysteretic Topology Evolution
permalink: "/publication/hysteretic-graph-odes/"
description: Introduces hysteretic topology evolution to mitigate global feature collapse
  in Graph ODEs, supported by theoretical analysis and experiments on node- and
  graph-level benchmarks.
---



**Qinhan Hou**, Jing Tang

**Accepted at NeurIPS 2026 · Main Track**

[OpenReview](https://openreview.net/forum?id=exnh1WJ5TA) · [Conference](https://nips.cc/Conferences/2026/Schedule?showEvent=150833) · [arXiv](https://arxiv.org/abs/2604.24293) · [PDF](https://arxiv.org/pdf/2604.24293) · [BibTeX](/files/hou2026hysteretic.bib)

## About this work

Diffusion-style Graph ODEs can fall into a *monostability trap*: as features propagate, they converge to a rank-one consensus that erases the differences between nodes. Within this class of dynamics, truly avoiding that collapse in the long run requires changing which edges carry information; smoother fixes only delay it.

This work introduces a *hysteretic mechanism* for topology evolution. Candidate edges carry latent bistable potentials in a double-well landscape, a force field conditioned on node features moves these potentials, and a smooth gate turns them into differentiable propagation weights. The analysis proves global and block-wise consensus results and a finite-horizon perturbation bound, and the resulting model, HGODE, is evaluated on node- and graph-level benchmarks.

## Versions

The current arXiv version (v2, November 2026) uses the NeurIPS title. The first version (v1, April 2026) was titled *Latent-Hysteresis Graph ODEs: Modeling Coupled Topology-Feature Evolution via Continuous Phase Transitions*.
