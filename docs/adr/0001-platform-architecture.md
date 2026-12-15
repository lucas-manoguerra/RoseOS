# ADR 0001: Platform architecture

- **Status:** Proposed
- **Date:** 2026-12-14

## Context

RoseOS aims to be a complete Linux distribution with a cohesive, premium desktop environment, with most first-party software written in Rust. The project needs clear boundaries between the compositor, shell, applications, UI contracts and underlying Linux services.

## Decision

1. Target Wayland as the native display protocol.
2. Evaluate Smithay as the compositor foundation.
3. Keep the desktop shell as a separate Wayland client process.
4. Define toolkit-independent UI contracts and design tokens.
5. Reuse mature Linux infrastructure rather than replacing kernel, init, service management or core system daemons.
6. Defer the final base distribution and UI framework decisions until documented technical evaluations are complete.

## Consequences

This enables independent development and testing of the compositor and shell, and preserves the option to replace the UI rendering framework. It also requires explicit protocol and service boundaries and an early integration prototype.
