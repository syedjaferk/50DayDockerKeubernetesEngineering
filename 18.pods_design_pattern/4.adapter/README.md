# 4. Adapter

A helper container that converts what the app produces into the format other tools expect.
The app is not changed.

```
legacy-app  ->  status.txt  ->  adapter  ->  :9100/metrics
```

## Run

```bash
kubectl apply -f pod.yaml
```

```bash
kubectl wait --for=condition=Ready pod/adapter-demo --timeout=120s
```

What the app writes:

```bash
kubectl exec adapter-demo -c legacy-app -- cat /shared/status.txt
```

Expected: `queue_length=17` (the number changes)

What the adapter serves:

```bash
kubectl exec adapter-demo -c legacy-app -- wget -q -O- http://localhost:9100/metrics
```

Expected:

```
# TYPE legacy_queue_length gauge
legacy_queue_length 17
```

## Clean up

```bash
kubectl delete -f pod.yaml
```
