---
layout: default
title: "Security"
tags: [security, sops, github-actions]
---

# Security

- Keep DNA encrypted at rest with SOPS+age (recommended).
- Use GitHub Actions only when necessary; prefer local runs.
- Never upload decrypted data as artifacts or commit them.
- Restrict repository secrets; rotate keys periodically.
