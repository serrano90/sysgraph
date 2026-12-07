impact of {{input.target}} (depth 1)
affected services: notifications (owner team-growth, consumes OrderPlaced @ orders.v1), billing (owner team-finance, consumes OrderPlaced @ orders.v1)
decisions: ADR-0002 Cross-domain calls go through events (accepted)
breaking: renaming or removing the event breaks both consumers
