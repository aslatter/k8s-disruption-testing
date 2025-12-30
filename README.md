Testing files for working with Kubernetes disruptions.

This repo contains demo workloads and a demo Karpenter node
pool for testing infrastructure disruptions on Kubernetes.

The node-pool has a `NoSchedule` taint of `example.com/termdemo`
and a label `node-pool: termdemo`.

All of the demo workloads tolerate this taint and have an affinity
for this label - this serves to isolate the effect of any disruptions
we'll cause.

## Resources

- `_node_pool.yaml` - a Karpenter node-pool suitable for the demo workloads.
- `workload_slow_pdb.yaml` - a deployment with 4 replicas which takes 1 minute
  per pod to come ready. The included PDB only allows one pod to be disrupted at
  a time.
- `workload_stuck_pdb.yaml` - a deployment with 3 replicas whose PDB requires
  3 available replicas (that is, the PDB is "stuck" and does not allow disruption)
- `workload_slow_shutdown.yaml` - a deployment with one replica which ignores
  SIGTERM and has a 10 minute termination grace period.

## Scripts

- `scripts/fake_node_condition.sh` - patches our demo node and sets a condition
  which Karpenter auto-repair will recognize as a condition which should trigger
  replacing the node. The condition is back-dated such that node-repair should
  kick in in 10 seconds. The condition and timing is specific to the AWS Karpenter
  provider.
