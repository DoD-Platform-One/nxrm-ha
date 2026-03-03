<!-- Warning: Do not manually edit this file. See notes on gluon + helm-docs at the end of this file for more information. -->
# nxrm-ha

![Version: 88.0.0-bb.0](https://img.shields.io/badge/Version-88.0.0--bb.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 3.88.0-08-4909530](https://img.shields.io/badge/AppVersion-3.88.0--08--4909530-informational?style=flat-square) ![Maintenance Track: bb_maintained](https://img.shields.io/badge/Maintenance_Track-bb_maintained-yellow?style=flat-square)

Resilient Deployment of Sonatype Nexus Repository - Universal Binary repository

## Upstream References

- <https://www.sonatype.com/products/sonatype-nexus-repository>

## Upstream Release Notes

The [upstream Nexus Repository Manager release notes](https://help.sonatype.com/en/release-notes.html) may help when reviewing this package.

## Learn More

- [Application Overview](docs/overview.md)
- [Other Documentation](docs/)

## Pre-Requisites

- Kubernetes Cluster deployed
- Kubernetes config installed in `~/.kube/config`
- Helm installed

Install Helm

https://helm.sh/docs/intro/install/

## Deployment

- Clone down the repository
- cd into directory

```bash
helm install nxrm-ha chart/
```

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| hostname | string | `"nexus"` | Big Bang Additions When Big Bang deploys packages, it expects certain integrations (Istio, monitoring, network policies) to be enabled by default. To ensure nxrm-ha works seamlessly with Big Bang deployments, the chart defaults match Big Bang's global configuration. See docs/BIGBANG_VALUES_PARITY.md for details. |
| domain | string | `"dev.bigbang.mil"` |  |
| networkPolicies | object | `{"egress":{"from":{"jobs":{"podSelector":{"matchLabels":{"app.kubernetes.io/component":"job","app.kubernetes.io/name":"nxrm-ha"}},"to":{"cidr":{"0.0.0.0/0:443":true}}},"nexus":{"podSelector":{"matchLabels":{"app.kubernetes.io/name":"nxrm-ha"}},"to":{"cidr":{"0.0.0.0/0:443":true}}},"postgresql":{"podSelector":{"matchLabels":{"app.kubernetes.io/name":"postgresql"}}}}},"enabled":true,"ingress":{"to":{"nexus:5000":{"from":{"definition":{"gateway":true}},"podSelector":{"matchLabels":{"app.kubernetes.io/name":"nxrm-ha"}}},"nexus:8081":{"from":{"definition":{"gateway":true,"monitoring":true}},"podSelector":{"matchLabels":{"app.kubernetes.io/name":"nxrm-ha"}}},"postgresql:5432":{"from":{"k8s":{"*/nxrm-ha":true}},"podSelector":{"matchLabels":{"app.kubernetes.io/name":"postgresql"}}}}}}` | Network Policies configuration (bb-common) See https://repo1.dso.mil/big-bang/product/packages/bb-common/-/tree/main/docs |
| istio | object | `{"authorizationPolicies":{"custom":[{"name":"allow-gateway-ingress","spec":{"action":"ALLOW","rules":[{"from":[{"source":{"namespaces":["istio-gateway"]}}]}],"selector":{"matchLabels":{"app.kubernetes.io/name":"nxrm-ha"}}}},{"name":"allow-monitoring","spec":{"action":"ALLOW","rules":[{"to":[{"operation":{"paths":["/service/rest/metrics/*"],"ports":["8081"]}}]},{"from":[{"source":{"namespaces":["monitoring"]}}],"to":[{"operation":{"ports":["8081"]}}]}],"selector":{"matchLabels":{"app.kubernetes.io/name":"nxrm-ha"}}}},{"name":"allow-postgres-nexus","spec":{"action":"ALLOW","rules":[{"from":[{"source":{"namespaces":["{{ .Release.Namespace }}"]}}]},{"to":[{"operation":{"ports":["5432"]}}]}],"selector":{"matchLabels":{"app.kubernetes.io/name":"postgresql"}}}}],"enabled":true},"enabled":true,"mtls":{"mode":"STRICT"},"sidecar":{"enabled":true,"outboundTrafficPolicyMode":"REGISTRY_ONLY"}}` | Istio configuration (bb-common) |
| routes | object | `{"inbound":{"nexus":{"enabled":true,"gateways":["istio-gateway/public-ingressgateway"],"hosts":["{{ .Values.hostname }}.{{ .Values.domain }}"],"port":8081,"service":"nxrm-ha"}},"outbound":{"nuget":{"enabled":true,"hosts":["api.nuget.org"]},"sonatype":{"enabled":true,"hosts":["repo1.maven.org","oss.sonatype.org","repository.sonatype.org"]}}}` | Routes configuration (bb-common) Generates VirtualServices and ServiceEntries |
| custom_admin_password | string | `""` |  |
| custom_metrics_password | string | `""` |  |
| monitoring.enabled | bool | `true` |  |
| monitoring.serviceMonitor.createMetricsUser | bool | `false` |  |
| monitoring.serviceMonitor.additionalLabels | object | `{}` |  |
| monitoring.serviceMonitor.scheme | string | `"http"` |  |
| realms[0] | string | `"NexusAuthenticatingRealm"` |  |
| sso.enabled | bool | `false` |  |
| sso.idp_data.entityId | string | `""` |  |
| sso.idp_data.usernameAttribute | string | `""` |  |
| sso.idp_data.firstNameAttribute | string | `""` |  |
| sso.idp_data.lastNameAttribute | string | `""` |  |
| sso.idp_data.emailAttribute | string | `""` |  |
| sso.idp_data.groupsAttribute | string | `""` |  |
| sso.idp_data.validateResponseSignature | bool | `true` |  |
| sso.idp_data.validateAssertionSignature | bool | `true` |  |
| sso.idp_data.idpMetadata | string | `""` |  |
| sso.role[0].id | string | `"nexus"` |  |
| sso.role[0].name | string | `"nexus"` |  |
| sso.role[0].description | string | `"nexus group"` |  |
| sso.role[0].privileges[0] | string | `"nx-all"` |  |
| sso.role[0].roles[0] | string | `"nx-admin"` |  |
| proxy.enabled | bool | `false` |  |
| proxy.request.tid | int | `1` |  |
| proxy.request.action | string | `"coreui_HttpSettings"` |  |
| proxy.request.method | string | `"update"` |  |
| proxy.request.type | string | `"rpc"` |  |
| proxy.request.data[0].userAgentSuffix | string | `nil` |  |
| proxy.request.data[0].timeout | string | `nil` |  |
| proxy.request.data[0].retries | string | `nil` |  |
| proxy.request.data[0].httpEnabled | bool | `false` |  |
| proxy.request.data[0].httpHost | string | `nil` |  |
| proxy.request.data[0].httpPort | string | `nil` |  |
| proxy.request.data[0].httpAuthEnabled | string | `nil` |  |
| proxy.request.data[0].httpAuthUsername | string | `nil` |  |
| proxy.request.data[0].httpAuthPassword | string | `nil` |  |
| proxy.request.data[0].httpAuthNtlmHost | string | `nil` |  |
| proxy.request.data[0].httpAuthNtlmDomain | string | `nil` |  |
| proxy.request.data[0].httpsEnabled | bool | `false` |  |
| proxy.request.data[0].httpsHost | string | `nil` |  |
| proxy.request.data[0].httpsPort | string | `nil` |  |
| proxy.request.data[0].httpsAuthEnabled | string | `nil` |  |
| proxy.request.data[0].httpsAuthUsername | string | `nil` |  |
| proxy.request.data[0].httpsAuthPassword | string | `nil` |  |
| proxy.request.data[0].httpsAuthNtlmHost | string | `nil` |  |
| proxy.request.data[0].httpsAuthNtlmDomain | string | `nil` |  |
| proxy.request.data[0].nonProxyHosts | list | `[]` |  |
| job_image.repository | string | `"registry1.dso.mil/ironbank/redhat/ubi/ubi9-minimal"` |  |
| job_image.tag | float | `9.7` |  |
| job_image.pullPolicy | string | `"IfNotPresent"` |  |
| nexus.database.host | string | `""` |  |
| nexus.database.user | string | `""` |  |
| nexus.database.password | string | `""` |  |
| nexus.blobstores.enabled | bool | `false` |  |
| nexus.blobstores.blobstore | list | `[]` | `.type` must be one of `s3`, `azure`, or `file`. `.blobstore_data` must match the schema described in the [Nexus blobstore API docs](https://help.sonatype.com/en/blob-store-api.html) for more details. |
| nexus.repository.enabled | bool | `false` |  |
| nexus.repository.repo | list | `[]` |  |
| nexus.docker.enabled | bool | `false` |  |
| openshift | bool | `false` |  |
| bbtests.enabled | bool | `false` |  |
| bbtests.cypress.enabled | bool | `true` |  |
| bbtests.cypress.artifacts | bool | `true` |  |
| bbtests.cypress.envs.cypress_nexus_url | string | `"http://nxrm-ha:8081"` |  |
| bbtests.cypress.envs.cypress_nexus_user | string | `"admin"` |  |
| bbtests.cypress.secretEnvs[0].name | string | `"cypress_nexus_pass"` |  |
| bbtests.cypress.secretEnvs[0].valueFrom.secretKeyRef.name | string | `"nxrm-ha-adminsecret"` |  |
| bbtests.cypress.secretEnvs[0].valueFrom.secretKeyRef.key | string | `"nexus-admin-password"` |  |
| bbtests.cypress.resources.requests.cpu | int | `2` |  |
| bbtests.cypress.resources.requests.memory | string | `"4Gi"` |  |
| bbtests.cypress.resources.limits.cpu | int | `2` |  |
| bbtests.cypress.resources.limits.memory | string | `"4Gi"` |  |
| bbtests.scripts.enabled | bool | `false` |  |
| bbtests.scripts.image | string | `"registry1.dso.mil/bigbang-ci/devops-tester:1.1.2"` |  |
| bbtests.scripts.additionalVolumes[0].name | string | `"docker-config"` |  |
| bbtests.scripts.additionalVolumes[0].secret.secretName | string | `"private-registry"` |  |
| bbtests.scripts.additionalVolumes[0].secret.items[0].key | string | `".dockerconfigjson"` |  |
| bbtests.scripts.additionalVolumes[0].secret.items[0].path | string | `"auth.json"` |  |
| bbtests.scripts.additionalVolumeMounts[0].name | string | `"docker-config"` |  |
| bbtests.scripts.additionalVolumeMounts[0].mountPath | string | `"/.docker/"` |  |
| bbtests.scripts.envs.docker_host | string | `"{{ include \"nexus.fullname\" . }}-docker-5000:5000"` |  |
| bbtests.scripts.envs.docker_user | string | `"admin"` |  |
| bbtests.scripts.envs.docker_host_tls_enabled | string | `"false"` |  |
| bbtests.scripts.secretEnvs[0].name | string | `"docker_password"` |  |
| bbtests.scripts.secretEnvs[0].valueFrom.secretKeyRef.name | string | `"{{ include \"nexus.adminSecretName\" . }}"` |  |
| bbtests.scripts.secretEnvs[0].valueFrom.secretKeyRef.key | string | `"nexus-admin-password"` |  |
| upstream | object | Upstream chart values | We are exposing only the keys that BigBang overrides from the upstream chart.  Please refer to the upstream chart via "helm show values ./chart/charts/<upstream-package.tar.gz>" for other value configs. # Beginning of Gitlab Upstream configuration for passthrough settings. |
| upstream.statefulset.imagePullSecrets.secret | string | `""` | The base64 encoded dockerconfigjson |
| upstream.statefulset.imagePullSecrets.existingSecret | object | `{"enabled":true,"name":"private-registry"}` | Use an existing imagePullSecret created by a secrets operator |
| upstream.statefulset.imagePullSecrets.existingSecret.enabled | bool | `true` | By default the existing secret is disabled, set this to true in order to provide an existing imagePullSecret |
| upstream.statefulset.imagePullSecrets.existingSecret.name | string | `"private-registry"` | The existing imagePullSecret name |
| upstream.secret.db | object | `{"host":"nxrm_db_host","hostAlias":"nxrm_db_host_alias","password":"nxrm_db_password","passwordAlias":"nxrm_db_password_alias","user":"nxrm_db_user","userAlias":"nxrm_db_user_alias"}` | Use an existing secret for the database variables: DB_NAME, DB_HOST, DB_USER, DB_PASSWORD |
| upstream.secret.existingDbSecret | object | `{"enabled":true}` | Use an existing secret for the database variables: DB_NAME, DB_HOST, DB_USER, DB_PASSWORD |
| upstream.secret.existingDbSecret.enabled | bool | `true` | Enabled the use of an already created secret, you need to uncomment the values from additionalEnv |
| upstream.secret.license.existingSecret | bool | `false` | Use an already created secret with the license contents in base64, it takes the name from the above field -> name: nexus-repo-license.lic and the mount path from below: licenseSecret.mountPath |
| upstream.nexus.extraLabels | object | `{"app":"nxrm-ha"}` | Add app label for Prometheus ServiceMonitor compatibility |
| postgresql.install | bool | `true` |  |
| postgresql.fullnameOverride | string | `"nexus-postgresql"` |  |
| postgresql.auth.database | string | `"nexus"` |  |
| postgresql.auth.username | string | `"postgres"` |  |
| postgresql.auth.postgresPassword | string | `""` |  |
| postgresql.persistence.size | string | `"8Gi"` |  |
| postgresql.image.registry | string | `"registry1.dso.mil"` |  |
| postgresql.image.repository | string | `"ironbank/opensource/postgres/postgresql"` |  |
| postgresql.image.tag | string | `"16"` |  |
| postgresql.image.pullPolicy | string | `"IfNotPresent"` |  |
| postgresql.primary.extendedConfiguration | string | `"ALTER SYSTEM SET max_connections = 350;\nALTER SYSTEM SET shared_buffers = '256MB';\nSELECT pg_reload_conf();\n"` |  |
| postgresql.resources.requests.memory | string | `"1Gi"` |  |
| postgresql.resources.requests.cpu | string | `"500m"` |  |
| postgresql.resources.limits.memory | string | `"2Gi"` |  |
| postgresql.resources.limits.cpu | string | `"1"` |  |

## Contributing

Please see the [contributing guide](./CONTRIBUTING.md) if you are interested in contributing.

---

_This file is programatically generated using `helm-docs` and some BigBang-specific templates. The `gluon` repository has [instructions for regenerating package READMEs](https://repo1.dso.mil/big-bang/product/packages/gluon/-/blob/master/docs/bb-package-readme.md)._

