# IP and Usage Notes

This repository is a community preview reference implementation published by Albert Jee.

## What Is Included

The scaffold demonstrates the correlation model architecture used to identify identities
with repeated multi-signal behavioral concentration in Microsoft Entra telemetry.
The signal families, correlation approach, and output structure reflect the actual detection model.

## What Is Intentionally Excluded

- Calibrated scoring thresholds tuned against real tenant baselines
- Identity normalization and reconciliation logic
- Evidence synthesis across extended telemetry sources
- Conditional Access-aware signal interpretation
- Performance optimization for large tenants
- CASB and egress enrichment integration

## Usage Rights

Published for architectural reference and educational purposes.
Not licensed for production deployment without modification and tenant-specific calibration.
Commercial use, redistribution, or derivative works require written permission.
Contact: linkedin.com/in/albertjee

## IP Notice

The detection model, scoring philosophy, signal family taxonomy, and concentration band
framework are the intellectual property of Albert Jee.

(c) 2026 Albert Jee. All rights reserved.
