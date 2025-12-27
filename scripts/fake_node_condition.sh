#!/bin/bash

#
# Set a failing condition on a test-node, back-dated such
# that node-auto-repair will act on the failure in 10 seconds
#

set -eu

NODE="$(kubectl get nodes -l node-pool=termdemo -o jsonpath='{.items[0].metadata.name}')"
NOW="$(date -u -d '590 seconds ago' +%FT%TZ)"

kubectl patch node "$NODE" \
  --subresource=status \
  --type=strategic \
  -p "{
    \"status\": {
      \"conditions\": [
        {
          \"type\": \"AcceleratedHardwareReady\",
          \"status\": \"False\",
          \"reason\": \"ManualTest\",
          \"message\": \"Simulated node monitoring agent failure\",
          \"lastHeartbeatTime\": \"${NOW}\",
          \"lastTransitionTime\": \"${NOW}\"
        }
      ]
    }
  }"

