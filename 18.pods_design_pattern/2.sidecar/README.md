# 2. Sidecar

A helper container that runs next to the app for its whole life and adds a feature, without changing the app.
Here the app only writes to a file. The sidecar prints that file, so `kubectl logs` can read it.

## Run

```bash
kubectl apply -f pod.yaml
```

```bash
kubectl get pod sidecar-demo
```

`READY` shows `2/2`.

```bash
kubectl logs sidecar-demo -c log-shipper
```

Expected: lines such as `10:15:02 order #1 created`

The app container itself prints nothing:

```bash
kubectl logs sidecar-demo -c app
```

## Native sidecar

The same idea, but Kubernetes guarantees the sidecar starts before the app and stops after it.

```bash
kubectl apply -f native-sidecar.yaml
```

```bash
kubectl logs native-sidecar-demo -c log-shipper
```

## Clean up

```bash
kubectl delete -f pod.yaml -f native-sidecar.yaml
```
