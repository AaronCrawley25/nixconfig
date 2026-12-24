{ self, inputs, ... }: {
  flake.nixosModules.k3s-server = { pkgs, lib, ... }: {
    imports = [
      self.nixosModules.k3s-common
    ];

    services.k3s = {
      role = "server";

      disable = [
        "servicelb"
        "traefik"
        # "local-storage"
      ];

      extraFlags = [
        # Expose metrics
        "--etcd-expose-metrics"
        "--kube-controller-manager-arg=\"bind-address=0.0.0.0\""
        "--kube-scheduler-arg=\"bind-address=0.0.0.0\""

        # Reduce load
        "--disable-helm-controller"
        "--etcd-snapshot-schedule-cron '0 */12 * * *'"
        "--etcd-snapshot-retention 5"
        "--etcd-arg 'heartbeat-interval=500'"
        "--etcd-arg 'election-timeout=5000'"
        "--etcd-arg 'quota-backend-bytes=2147483648'"
        "--kube-apiserver-arg 'max-requests-inflight=100'"
        "--kube-apiserver-arg 'max-mutating-requests-inflight=50'"
        "--kube-apiserver-arg 'event-ttl=30m'"
        "--kube-apiserver-arg 'default-watch-cache-size=50'"
        "--kube-controller-manager-arg 'node-monitor-grace-period=60s'"
        "--kube-controller-manager-arg 'concurrent-deployment-syncs=2'"
        "--kube-controller-manager-arg 'concurrent-replicaset-syncs=2'"
        "--kubelet-arg 'system-reserved=cpu=500m,memory=512Mi'"
        "--kubelet-arg 'kube-reserved=cpu=500m,memory=512Mi'"
        "--kubelet-arg 'eviction-hard=memory.available<300Mi'"
        "--kubelet-arg 'max-pods=30'"
      ];
    };
  };
}
