# Solution walkthrough (spoilers!)

## Read the chart first

`values.yaml` and `templates/` reveal the keys: `image.repository`,
`labels.stage`, `replicaCount`, `route.tls.enabled`, `resources`
(passed verbatim to the container spec).

## devel.yaml

```yaml
image:
  repository: image-registry.openshift-image-registry.svc:5000/devel/client-backend
labels:
  stage: devel
resources:
  limits:
    cpu: 25m
    memory: 512Mi
```

```bash
oc project devel
helm install client-backend-devel src/main/helm -f src/main/helm/devel.yaml
```

## production.yaml

```yaml
image:
  repository: image-registry.openshift-image-registry.svc:5000/prod/client-backend
labels:
  stage: production
replicaCount: 5
route:
  tls:
    enabled: true
resources:
  limits:
    cpu: 500m
    memory: 1Gi
```

```bash
oc project prod
helm install client-backend-production src/main/helm -f src/main/helm/production.yaml
```

## Verify

```bash
helm list -n devel; helm list -n prod
oc get pods -n prod              # 5 replicas
oc get deploy,svc,route -n devel --show-labels    # stage=devel
oc get route -n prod -o jsonpath='{..spec.tls.termination}'   # edge
curl https://client-backend-production-prod.apps.lab.predictiv.app/health
```

Useful during authoring: `helm template <name> src/main/helm -f <file>`
renders without installing; `helm upgrade` re-applies after edits.
