# 3. Ambassador

A proxy container that handles the app's outgoing connections. The app always calls `localhost`.
If the real server changes, you change the ambassador, not the app.

```
app  ->  localhost:6379 (ambassador)  ->  redis Service  ->  redis pod
```

## Run

```bash
kubectl apply -f redis.yaml -f pod.yaml
```

```bash
kubectl rollout status deploy/redis
```

```bash
kubectl wait --for=condition=Ready pod/ambassador-demo --timeout=120s
```

Write and read through `localhost`:

```bash
kubectl exec ambassador-demo -c app -- redis-cli -h 127.0.0.1 set greeting "hello via ambassador"
```

```bash
kubectl exec ambassador-demo -c app -- redis-cli -h 127.0.0.1 get greeting
```

Check that the data really is in the Redis server:

```bash
kubectl exec deploy/redis -- redis-cli get greeting
```

## Clean up

```bash
kubectl delete -f pod.yaml -f redis.yaml
```
