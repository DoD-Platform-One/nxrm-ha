<!-- Warning: Do not manually edit this file. See notes on gluon + helm-docs at the end of this file for more information. -->
# nxrm-ha

![Version: 84.0.0-bb.0](https://img.shields.io/badge/Version-84.0.0--bb.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 3.84.0](https://img.shields.io/badge/AppVersion-3.84.0-informational?style=flat-square) ![Maintenance Track: bb_integrated](https://img.shields.io/badge/Maintenance_Track-bb_integrated-green?style=flat-square)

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
| hostname | string | `"nexus"` | Big Bang Additions |
| domain | string | `"dev.bigbang.mil"` |  |
| commonLabels."app.kubernetes.io/name" | string | `"nexus-repository-manager"` |  |
| commonLabels."app.kubernetes.io/version" | string | `"3.84.0-03"` |  |
| commonLabels."app.kubernetes.io/component" | string | `"repository"` |  |
| commonLabels."app.kubernetes.io/part-of" | string | `"nexus-repository-manager"` |  |
| commonLabels."app.kubernetes.io/managed-by" | string | `"Helm"` |  |
| istio.enabled | bool | `false` |  |
| istio.hardened.enabled | bool | `false` |  |
| istio.hardened.customAuthorizationPolicies | list | `[]` |  |
| istio.hardened.outboundTrafficPolicyMode | string | `"REGISTRY_ONLY"` |  |
| istio.hardened.customServiceEntries | list | `[]` |  |
| istio.hardened.monitoring.enabled | bool | `true` |  |
| istio.hardened.monitoring.namespaces[0] | string | `"monitoring"` |  |
| istio.hardened.monitoring.principals[0] | string | `"cluster.local/ns/monitoring/sa/monitoring-monitoring-kube-prometheus"` |  |
| istio.injection | string | `"disabled"` |  |
| istio.nexus.gateways[0] | string | `"istio-gateway/public-ingressgateway"` |  |
| istio.nexus.hosts[0] | string | `"{{ .Values.hostname }}.{{ .Values.domain }}"` |  |
| istio.mtls.mode | string | `"STRICT"` |  |
| networkPolicies.enabled | bool | `false` |  |
| networkPolicies.ingressLabels.app | string | `"istio-ingressgateway"` |  |
| networkPolicies.ingressLabels.istio | string | `"ingressgateway"` |  |
| networkPolicies.additionalPolicies | list | `[]` |  |
| custom_admin_password | string | `""` |  |
| custom_metrics_password | string | `""` |  |
| monitoring.enabled | bool | `false` |  |
| monitoring.serviceMonitor.createMetricsUser | bool | `false` |  |
| monitoring.serviceMonitor.additionalLabels | object | `{}` |  |
| monitoring.serviceMonitor.scheme | string | `"http"` |  |
| license_key | string | `""` |  |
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
| job_image.tag | float | `9.5` |  |
| job_image.pullPolicy | string | `"IfNotPresent"` |  |
| nexus.blobstores.enabled | bool | `false` |  |
| nexus.blobstores.blobstore | list | `[]` | `.type` must be one of `s3`, `azure`, or `file`. `.blobstore_data` must match the schema described in the [Nexus blobstore API docs](https://help.sonatype.com/en/blob-store-api.html) for more details. |
| nexus.repository.enabled | bool | `false` |  |
| nexus.repository.repo | list | `[]` |  |
| nexus.docker.enabled | bool | `false` |  |
| openshift | bool | `false` |  |
| bbtests.enabled | bool | `false` |  |
| bbtests.cypress.enabled | bool | `true` |  |
| bbtests.cypress.artifacts | bool | `true` |  |
| bbtests.cypress.envs.cypress_nexus_url | string | `"http://nexus-repository-manager:8081"` |  |
| bbtests.cypress.envs.cypress_nexus_user | string | `"admin"` |  |
| bbtests.cypress.secretEnvs[0].name | string | `"cypress_nexus_pass"` |  |
| bbtests.cypress.secretEnvs[0].valueFrom.secretKeyRef.name | string | `"nexus-repository-manager-adminsecret"` |  |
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
| bbtests.scripts.envs.docker_host | string | `"nexus-nexus-repository-manager-docker-5000:5000"` |  |
| bbtests.scripts.envs.docker_user | string | `"admin"` |  |
| bbtests.scripts.envs.docker_host_tls_enabled | string | `"false"` |  |
| bbtests.scripts.secretEnvs[0].name | string | `"docker_password"` |  |
| bbtests.scripts.secretEnvs[0].valueFrom.secretKeyRef.name | string | `"nexus-repository-manager-adminsecret"` |  |
| bbtests.scripts.secretEnvs[0].valueFrom.secretKeyRef.key | string | `"nexus-admin-password"` |  |
| upstream | object | `{"aws":{"clusterRegion":"us-east-1","enabled":false,"externaldns":{"awsZoneType":"private","domainFilter":"example.com","enabled":false},"fluentbit":{"clusterName":"nxrm-nexus","enabled":false,"fluentBitVersion":"2.28.0"},"secretmanager":{"enabled":false}},"azure":{"enabled":false,"keyvault":{"enabled":false}},"config":{"data":null,"enabled":false,"mountPath":"/sonatype-nexus-conf"},"externalsecrets":{"enabled":false,"secrets":{"admin":{"adminPasswordKey":"nexusAdminPassword","providerSecretName":"adminSecretName","refreshInterval":"1h","valueIsJson":false},"database":{"dbHostKey":"host","dbPasswordKey":"password","dbUserKey":"username","providerSecretName":"dbSecretName","refreshInterval":"1h","valueIsJson":false},"license":{"decodingStrategy":null,"providerSecretName":"nexus-repo-license.lic","refreshInterval":"1h"},"nexusSecret":{"decodingStrategy":null,"enabled":false,"providerSecretName":"nexus-secret.json","refreshInterval":"1h"}},"secretstore":{"name":"nexus-secret-store","spec":{"provider":null}}},"fullnameOverride":"nexus-repository-manager","ingress":{"additionalRules":null,"annotations":null,"defaultRule":false,"dockersubdomain":false,"enabled":false,"host":null,"hostPath":"/","ingressClassName":null,"name":"nexus-ingress"},"logStorage":{"combineTaskLogs":true,"tailSecondaryLogs":true},"nameOverride":"nexus-repository-manager","namespaces":{"cloudwatchNs":{"enabled":false,"name":"amazon-cloudwatch"},"externaldnsNs":"nexus-externaldns","nexusNs":{"enabled":false,"name":""}},"nexus":{"containerSecurityContext":{"allowPrivilegeEscalation":false,"capabilities":{"add":["NET_BIND_SERVICE","CHOWN","DAC_OVERRIDE"],"drop":["ALL"]},"enabled":true,"readOnlyRootFilesystem":false,"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200},"docker":{"enabled":false,"protocol":"TCP","type":"NodePort"},"extraLabels":{},"extraSelectorLabels":{},"properties":{"data":null,"override":false},"securityContext":{"fsGroup":2000,"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200}},"pvc":{"accessModes":"ReadWriteOnce","existingClaim":null,"storage":"2Gi","volumeClaimTemplate":{"enabled":false}},"secret":{"aws":{"adminpassword":{"arn":"arn:aws:secretsmanager:us-east-1:000000000000:secret:admin-nxrm-password"},"license":{"arn":"arn:aws:secretsmanager:us-east-1:000000000000:secret:nxrm-nexus-license"},"nexusSecret":{"arn":"arn:aws:secretsmanager:us-east-1:000000000000:secret:nxrm-nexus-secrets-file","enabled":false},"rds":{"arn":"arn:aws:secretsmanager:us-east-1:000000000000:secret:nxrmrds-cred-nexus"}},"azure":{"keyvaultName":"yourazurekeyvault","nexusSecret":{"enabled":false},"tenantId":"azureTenantId","usePodIdentity":false,"useVMManagedIdentity":false,"userAssignedIdentityID":"userAssignedIdentityID"},"db":{"host":"nxrm_db_host","hostAlias":"nxrm_db_host_alias","password":"nxrm_db_password","passwordAlias":"nxrm_db_password_alias","user":"nxrm_db_user","userAlias":"nxrm_db_user_alias"},"dbSecret":{"enabled":false},"existingDbSecret":{"enabled":true},"license":{"existingSecret":false,"licenseSecret":{"enabled":false,"file":null,"fileContentsBase64":"your_license_file_contents_in_base_64","mountPath":"/var/nexus-repo-license"},"name":"nexus-repo-license.lic"},"nexusAdmin":{"alias":"admin-nxrm-password-alias","name":"nexusAdminPassword"},"nexusAdminSecret":{"adminPassword":"admin123","enabled":false},"nexusSecret":{"enabled":false,"mountPath":"/var/nexus-repo-secrets","name":"nexus-secret.json","secretKeyfile":"secretfileName"},"provider":"provider","secretProviderClass":"secretProviderClass"},"service":{"annotations":{},"headless":{"annotations":{},"publishNotReadyAddresses":true},"nexus":{"enabled":true,"port":8081,"protocol":"TCP","targetPort":8081,"type":"ClusterIP"}},"serviceAccount":{"annotations":null,"automountServiceAccountToken":false,"enabled":true,"labels":{},"name":"nexus-repository-deployment-sa"},"statefulset":{"additionalContainers":null,"additionalVolumeMounts":null,"additionalVolumes":null,"annotations":{},"auditLogContainer":{"image":{"repository":"registry1.dso.mil/ironbank/redhat/ubi/ubi9-minimal","tag":9.5},"resources":{"limits":{"cpu":"0.2","memory":"512Mi"},"requests":{"cpu":"0.1","memory":"256Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200}},"clustered":false,"container":{"additionalEnv":[{"name":"LICENSE_FILE","value":""},{"name":"DB_NAME","value":"nexus"},{"name":"DB_HOST","value":"nexus-postgresql"},{"name":"DB_USER","value":"postgres"},{"name":"DB_PASSWORD","valueFrom":{"secretKeyRef":{"key":"postgres-password","name":"nexus-postgresql"}}}],"containerPort":8081,"env":{"install4jAddVmParams":"-Xms2048m -Xmx2048m -Dnexus.loadAsOSS=true -Dnexus.license.autoInstall=false","jdbcUrlParams":null,"nexusDBName":"nexus","nexusDBPort":5432,"zeroDowntimeEnabled":false},"image":{"nexusInitContainerTag":"3.84.0-03","nexusTag":"3.84.0-03","repository":"registry1.dso.mil/ironbank/sonatype/nexus/nexus"},"pullPolicy":"IfNotPresent","resources":{"limits":{"cpu":"4","memory":"4Gi"},"requests":{"cpu":"4","memory":"4Gi"}},"terminationGracePeriod":120},"hostAliases":[],"imagePullSecrets":{"existingSecret":{"enabled":true,"name":"private-registry"},"secret":""},"initContainers":[{"args":["mkdir -p /nexus-data/etc /nexus-data/log /nexus-data/tmp\nmkdir -p /nexus-data/etc/logback\nmkdir -p /nexus-data/log/tasks\nmkdir -p /nexus-data/log/audit\ntouch -a /nexus-data/log/tasks/allTasks.log\ntouch -a /nexus-data/log/audit/audit.log\ntouch -a /nexus-data/log/request.log\n"],"command":["/bin/sh","-c"],"image":"registry1.dso.mil/ironbank/redhat/ubi/ubi9-minimal:9.5","name":"nexus-data-chown","securityContext":{"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200},"volumeMounts":[{"mountPath":"/nexus-data","name":"nexus-data"}]},{"args":["echo \"Waiting for PostgreSQL to be ready...\"\nuntil pg_isready -h ${DB_HOST} -p 5432 -U ${DB_USER}; do\n  echo \"PostgreSQL is not ready yet... waiting 2 seconds\"\n  sleep 2\ndone\necho \"PostgreSQL is ready!\"\n"],"command":["/bin/sh","-c"],"env":[{"name":"DB_HOST","value":"nexus-postgresql"},{"name":"DB_USER","value":"postgres"}],"image":"registry1.dso.mil/ironbank/opensource/postgres/postgresql:16.9","name":"wait-for-postgres","securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200}}],"livenessProbe":{"failureThreshold":6,"initialDelaySeconds":0,"path":"/","periodSeconds":60,"timeoutSeconds":1},"name":"nxrm-statefulset","nodeSelector":{},"podAnnotations":{},"podSecurityContext":{"enabled":true,"fsGroup":2000,"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200},"postStart":{"command":null},"preStart":{"command":null},"readinessProbe":{"failureThreshold":6,"initialDelaySeconds":0,"path":"/","periodSeconds":60,"timeoutSeconds":1},"replicaCount":1,"requestLogContainer":{"image":{"repository":"registry1.dso.mil/ironbank/redhat/ubi/ubi9-minimal","tag":9.5},"resources":{"limits":{"cpu":"0.2","memory":"512Mi"},"requests":{"cpu":"0.1","memory":"256Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200}},"serviceName":"nxrm-statefulset-service","startupProbe":{"failureThreshold":180,"initialDelaySeconds":0,"path":"/","periodSeconds":10,"timeoutSeconds":1},"taskLogContainer":{"image":{"repository":"registry1.dso.mil/ironbank/redhat/ubi/ubi9-minimal","tag":9.5},"resources":{"limits":{"cpu":"0.2","memory":"512Mi"},"requests":{"cpu":"0.1","memory":"256Mi"}},"securityContext":{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"runAsGroup":2000,"runAsNonRoot":true,"runAsUser":200}},"topologySpreadConstraints":[]},"storageClass":{"enabled":false,"name":"nexus-storage","provisioner":"provisionerName","reclaimPolicy":"Retain","volumeBindingMode":"WaitForFirstConsumer"}}` | End of BigBang Additions |
| upstream.statefulset.imagePullSecrets.secret | string | `""` | The base64 encoded dockerconfigjson |
| upstream.statefulset.imagePullSecrets.existingSecret | object | `{"enabled":true,"name":"private-registry"}` | Use an existing imagePullSecret created by a secrets operator |
| upstream.statefulset.imagePullSecrets.existingSecret.enabled | bool | `true` | By default the existing secret is disabled, set this to true in order to provide an existing imagePullSecret |
| upstream.statefulset.imagePullSecrets.existingSecret.name | string | `"private-registry"` | The existing imagePullSecret name |
| upstream.secret.db | object | `{"host":"nxrm_db_host","hostAlias":"nxrm_db_host_alias","password":"nxrm_db_password","passwordAlias":"nxrm_db_password_alias","user":"nxrm_db_user","userAlias":"nxrm_db_user_alias"}` | Use an existing secret for the database variables: DB_NAME, DB_HOST, DB_USER, DB_PASSWORD |
| upstream.secret.existingDbSecret | object | `{"enabled":true}` | Use an existing secret for the database variables: DB_NAME, DB_HOST, DB_USER, DB_PASSWORD |
| upstream.secret.existingDbSecret.enabled | bool | `true` | Enabled the use of an already created secret, you need to uncomment the values from additionalEnv |
| upstream.secret.license.existingSecret | bool | `false` | Use an already created secret with the license contents in base64, it takes the name from the above field -> name: nexus-repo-license.lic and the mount path from below: licenseSecret.mountPath |
| postgresql.install | bool | `true` |  |
| postgresql.fullnameOverride | string | `"nexus-postgresql"` |  |
| postgresql.auth.database | string | `"nexus"` |  |
| postgresql.auth.username | string | `"postgres"` |  |
| postgresql.auth.postgresPassword | string | `""` |  |
| postgresql.persistence.size | string | `"8Gi"` |  |
| postgresql.image.registry | string | `"registry1.dso.mil"` |  |
| postgresql.image.repository | string | `"ironbank/opensource/postgres/postgresql"` |  |
| postgresql.image.tag | string | `"16.9"` |  |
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

