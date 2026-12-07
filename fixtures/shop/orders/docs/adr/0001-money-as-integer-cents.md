---
id: ADR-0001
title: Store money as integer cents
status: accepted
date: 2026-03-02
deciders: [team-checkout]
scope:
  services: [orders]
---

## Context
Floating point rounding caused wrong totals.

## Decision
All money values are stored and sent as integer cents.

## Consequences
Clients format amounts for display.
