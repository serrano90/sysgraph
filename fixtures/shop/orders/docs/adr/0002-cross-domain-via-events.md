---
id: ADR-0002
title: Cross-domain calls go through events
status: accepted
date: 2026-05-11
deciders: [team-platform]
scope:
  domains: [ordering, payments]
  events: [OrderPlaced, PaymentCaptured]
---

## Context
Synchronous calls between ordering and payments caused cascading failures.

## Decision
Ordering and payments talk to each other only through events.

## Consequences
Orders must handle payment results asynchronously.
