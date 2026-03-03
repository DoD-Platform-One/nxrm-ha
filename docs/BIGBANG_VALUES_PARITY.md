# Big Bang Values Parity

This document describes the default values in nxrm-ha that are set to match Big Bang's global defaults for consistency when deploying as a Big Bang package.

## Overview

When Big Bang deploys packages, it expects certain integrations (Istio, monitoring, network policies) to be enabled by default. To ensure nxrm-ha works seamlessly with Big Bang deployments, the chart defaults match Big Bang's global configuration.

## Parity Reference

The following values are set to match Big Bang's `chart/values.yaml` defaults:

| nxrm-ha Value | Default | Big Bang Reference | Notes |
|---------------|---------|-------------------|-------|
| `networkPolicies.enabled` | `true` | `networkPolicies.enabled: true` (line 149) | BB enables network policies globally |
| `istio.enabled` | `true` | `istiod.enabled: true`, `istioGateway.enabled: true` | BB deploys Istio by default |
| `istio.sidecar.enabled` | `true` | Follows istio enablement | Sidecar injection for traffic control |
| `istio.authorizationPolicies.enabled` | `true` | Standard for hardened deployments | Creates deny-all + allow policies |
| `routes.inbound.nexus.enabled` | `true` | Follows istio enablement | VirtualService for ingress traffic |
| `monitoring.enabled` | `true` | `monitoring.enabled: true` (line 1017) | BB enables monitoring globally |

## Big Bang Global Values Location

Reference file: `bigbang/chart/values.yaml`

Key sections:
- **Network Policies**: Lines 147-210
- **Istio Components**: Lines 220-430 (istioCNI, istioCRDs, istiod, istioGateway)
- **Monitoring**: Lines 1015-1065
- **Nexus Package Config**: Lines 1565-1632

## Disabling Integrations

For standalone deployments without Big Bang, disable these integrations:

```yaml
networkPolicies:
  enabled: false

istio:
  enabled: false
  sidecar:
    enabled: false
  authorizationPolicies:
    enabled: false

routes:
  inbound:
    nexus:
      enabled: false

monitoring:
  enabled: false
```

## Values NOT Changed

The following values remain at their current defaults as they are package-specific and not global Big Bang settings:

| Value | Default | Reason |
|-------|---------|--------|
| `istio.mtls.mode` | `STRICT` | Package security choice, not BB global |
| `istio.sidecar.outboundTrafficPolicyMode` | `REGISTRY_ONLY` | Hardened default for this package |
| `sso.enabled` | `false` | Requires explicit configuration |
| `bbtests.enabled` | `false` | Only enabled during CI/CD testing |

## Maintenance

When Big Bang updates its global defaults, this chart should be reviewed for parity. Check:

1. `bigbang/chart/values.yaml` for changes to:
   - `networkPolicies` section
   - Istio component defaults (`istiod`, `istioGateway`, etc.)
   - `monitoring` section

2. Update this chart's `values.yaml` accordingly

3. Update this document with any changes

## Related Documentation

- [bb-common Network Policies](https://repo1.dso.mil/big-bang/product/packages/bb-common/-/tree/main/docs)
- [Big Bang Package Integration](https://repo1.dso.mil/big-bang/bigbang/-/blob/master/docs/understanding-bigbang/package-architecture/README.md)
