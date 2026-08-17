# client-backend

Client backend service with a Helm chart under `src/main/helm/`.
EX288 Helm practice task below.

## Practice task

Check out the source code from
`https://github.com/kesibbs/client-backend.git` and find the Helm chart
in `client-backend/src/main/helm`.

Using the file `src/main/helm/devel.yaml`, add the values required to
meet the following requirements:

- Set the image repository to:
  `image-registry.openshift-image-registry.svc:5000/devel/client-backend`
- Set the label `stage` to `devel`
- Configure the application resource limits as follows:
  - For the CPU, set `25m`
  - For the memory, set `512Mi`
- Deploy the application to the project **devel** using the values file
  `devel.yaml` and name it **client-backend-devel**

Using the file `src/main/helm/production.yaml`, add the values required
to meet the following requirements:

- Set the image repository to:
  `image-registry.openshift-image-registry.svc:5000/prod/client-backend`
- Set the label `stage` to `production`
- Increase the number of Pods to **5**
- Secure the public access to the application using **TLS**
- Configure the application resource limits as follows:
  - For the CPU, set `500m`
  - For the memory, set `1Gi`
- Deploy the application to the project **prod** using the values file
  `production.yaml` and name it **client-backend-production**

Discover the value keys by reading the chart (`values.yaml` and
`templates/`) — that is the skill being tested.

A full walkthrough is in [SOLUTION.md](SOLUTION.md) — attempt it first.
