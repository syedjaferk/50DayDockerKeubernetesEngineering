# Pod design patterns

Four ways to use more than one container in a pod. Each folder has its own code and README.

| Folder | Helper container runs | What it does | Example here |
|---|---|---|---|
| `1.init_container` | before the app, then exits | prepares | wait for a backend, then create the web page |
| `2.sidecar` | next to the app, whole life | adds a feature | print a log file to stdout |
| `3.ambassador` | next to the app | proxies outgoing calls | app reaches Redis on `localhost` |
| `4.adapter` | next to the app | converts the app's output | turn a text status into Prometheus metrics |

All containers in one pod share the network (`localhost`) and can share files through a volume.

## Before you start

```bash
minikube start
```

Run the commands in each README from inside that folder.
