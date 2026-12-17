---
layout: page
title: Funding & Supporters
description: Our funders, supporters, and how to become an OLS supporter.
image: https://images.unsplash.com/photo-1429962714451-bb934ecdc4ec?ixlib=rb-1.2.1&ixid=MnwxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1650&q=80
photos:
  name: Anthony DELANOIX
  license: Unsplash License
  url: https://unsplash.com/photos/hzgs56Ze49s
---

{% assign organizations = site.data.organizations %}

OLS is supported through a mix of philanthropic support, personal donations, grant funding, and partnerships with institutions. Personal donations come from mentors, experts and other contributors of OLS who chose to donate the honoraria for their work to our general funds, as well as from fundraising campaigns, e.g. during cohort graduations.

# Funding

## Funders

OLS has been funded by the following organisations!

<div class="entities">
{% assign funder_ids = site.data.funding | map: "funder" | uniq %}
{% for id in funder_ids %}
    {% assign entity = organizations[id] %}
    {% include _includes/external-entities.html entity=entity type='funder' %}
{% endfor %}
</div>

## Funding details

In the table below, we list our funding from philanthropies, grants, and institutional partnerships.

Funder | Amount | Duration  | Date of Award | Purpose | Proposal
---|---|---|---|---|---
{% for f in site.data.funding -%}
[{{ organizations[f.funder].name }}]({{ organizations[f.funder].website }}) | {{ f.amount }} {{ f.currency }} | {{ f.duration }} | {{ f.date_award }} | {{ f.purpose }}  | {% if f.proposal %}[Proposal]({{ f.proposal }}){% endif %}
{% endfor %}

# Supporters

OLS initiatives have been made possible thanks to our supporters!


<div class="entities">
{% for p in site.data.community.sponsors %}
    {% assign entity = organizations[p.organization] %}
    {% assign details = p.details %}
    {% include _includes/external-entities.html entity=entity type='partner' details=details %}
{% endfor %}
</div>

## How to become a supporter?

Please contact us at team@we-are-ols.org!