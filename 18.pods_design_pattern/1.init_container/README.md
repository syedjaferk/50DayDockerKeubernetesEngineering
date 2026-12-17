# 1. Init container

Init containers run in order, before the app. The app does not start until each one exits successfully.
Use them to wait for a database, download config or fix file permissions.

## Run

```bash
kubectl apply -f pod.yaml
```

```bash
kubectl get pod init-demo
```

The status stays `Init:0/2`, because the `backend` Service does not exist yet.

```bash
kubectl logs init-demo -c wait-for-backend
```

Now create the Service:

```bash
kubectl apply -f backend-service.yaml
```

```bash
kubectl get pod init-demo -w
```

Wait for `Running` (press Ctrl+C to stop watching), then read the page:

```bash
kubectl exec init-demo -c web -- wget -q -O- http://localhost
```

Expected: `Hello, this page was made by an init container`

## Clean up

```bash
kubectl delete -f pod.yaml -f backend-service.yaml
```
