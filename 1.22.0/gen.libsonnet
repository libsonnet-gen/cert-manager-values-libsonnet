{
  acmesolver: {
    image: {
      // Setting a digest pins the image. If a tag is also set, the rendered reference will include both ("image:tag@digest"), though only the digest will be used for pulling.
      withDigest(digest): { acmesolver+: { image+: { digest: digest } } },
      // The image name for the cert-manager acmesolver.
      //
      // Default: `"cert-manager-acmesolver"`
      withName(name): { acmesolver+: { image+: { name: name } } },
      // Kubernetes imagePullPolicy on Deployment.
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { acmesolver+: { image+: { pullPolicy: pullPolicy } } },
      // Deprecated: per-component registry prefix.
      //
      // If set, this value is *prepended* to the image repository that the chart would otherwise render. This applies both when `acmesolver.image.repository` is set and when the repository is computed from
      // `imageRegistry` + `imageNamespace` + `acmesolver.image.name`.
      //
      // This can produce "double registry" style references such as `legacy.example.io/quay.io/jetstack/...`. Prefer using the global `imageRegistry`/`imageNamespace` values.
      withRegistry(registry): { acmesolver+: { image+: { registry: registry } } },
      // Full repository override (takes precedence over `imageRegistry`, `imageNamespace`, and `acmesolver.image.name`).
      //
      // Default: `""`
      withRepository(repository): { acmesolver+: { image+: { repository: repository } } },
      // Override the image tag to deploy by setting this variable. If no value is set, the chart's appVersion is used.
      withTag(tag): { acmesolver+: { image+: { tag: tag } } },
    },
    withImage(image): { acmesolver+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { acmesolver+: { image+: image } },
    // A Kubernetes Runtime Class to apply to ACME HTTP01 solver pods, if required. For more information, see [Runtime Class](https://kubernetes.io/docs/concepts/containers/).
    //
    // For example:
    // runtimeClassName: gvisor
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { acmesolver+: { runtimeClassName: runtimeClassName } },
  },
  cainjector: {
    image: {
      // Setting a digest pins the image. If a tag is also set, the rendered reference will include both ("image:tag@digest"), though only the digest will be used for pulling.
      withDigest(digest): { cainjector+: { image+: { digest: digest } } },
      // The image name for the cert-manager cainjector.
      //
      // Default: `"cert-manager-cainjector"`
      withName(name): { cainjector+: { image+: { name: name } } },
      // Kubernetes imagePullPolicy on Deployment.
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { cainjector+: { image+: { pullPolicy: pullPolicy } } },
      // Deprecated: per-component registry prefix.
      //
      // If set, this value is *prepended* to the image repository that the chart would otherwise render. This applies both when `cainjector.image.repository` is set and when the repository is computed from
      // `imageRegistry` + `imageNamespace` + `cainjector.image.name`.
      //
      // This can produce "double registry" style references such as `legacy.example.io/quay.io/jetstack/...`. Prefer using the global `imageRegistry`/`imageNamespace` values.
      withRegistry(registry): { cainjector+: { image+: { registry: registry } } },
      // Full repository override (takes precedence over `imageRegistry`, `imageNamespace`, and `cainjector.image.name`).
      //
      // Default: `""`
      withRepository(repository): { cainjector+: { image+: { repository: repository } } },
      // Override the image tag to deploy by setting this variable. If no value is set, the chart's appVersion will be used.
      withTag(tag): { cainjector+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { cainjector+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { cainjector+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapTolerations(f): { cainjector+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { cainjector+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { cainjector+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { cainjector+: { volumes: std.map(f, super.volumes) } },
    networkPolicy: {
      // Transforms each element using the function f.
      mapEgress(f): { cainjector+: { networkPolicy+: { egress: std.map(f, super.egress) } } },
      // Transforms each element using the function f.
      mapIngress(f): { cainjector+: { networkPolicy+: { ingress: std.map(f, super.ingress) } } },
      // Egress rule for the cainjector network policy. By default, it allows all outbound traffic to ports 80 and 443, as well as DNS ports.
      //
      // Default: `[{"ports":[{"port":80,"protocol":"TCP"},{"port":443,"protocol":"TCP"},{"port":53,"protocol":"TCP"},{"port":53,"protocol"...`
      withEgress(egress): { cainjector+: { networkPolicy+: { egress: if std.isArray(v=egress) then egress else [egress] } } },
      // Egress rule for the cainjector network policy. By default, it allows all outbound traffic to ports 80 and 443, as well as DNS ports.
      //
      // Default: `[{"ports":[{"port":80,"protocol":"TCP"},{"port":443,"protocol":"TCP"},{"port":53,"protocol":"TCP"},{"port":53,"protocol"...`
      //
      // **Note:** This function appends passed data to existing values
      withEgressMixin(egress): { cainjector+: { networkPolicy+: { egress+: if std.isArray(v=egress) then egress else [egress] } } },
      // Create network policies for the cainjector.
      //
      // Default: `false`
      withEnabled(enabled): { cainjector+: { networkPolicy+: { enabled: enabled } } },
      // Ingress rule for the webhook cainjector policy.
      // By default all pods are allowed access to:
      //   http-metrics port
      //
      // Default: `[{"ports":[{"port":"http-metrics","protocol":"TCP"}]}]`
      withIngress(ingress): { cainjector+: { networkPolicy+: { ingress: if std.isArray(v=ingress) then ingress else [ingress] } } },
      // Ingress rule for the webhook cainjector policy.
      // By default all pods are allowed access to:
      //   http-metrics port
      //
      // Default: `[{"ports":[{"port":"http-metrics","protocol":"TCP"}]}]`
      //
      // **Note:** This function appends passed data to existing values
      withIngressMixin(ingress): { cainjector+: { networkPolicy+: { ingress+: if std.isArray(v=ingress) then ingress else [ingress] } } },
    },
    podDisruptionBudget: {
      // Enable or disable the PodDisruptionBudget resource.
      //
      // This prevents downtime during voluntary disruptions such as during a Node upgrade. For example, the PodDisruptionBudget will block `kubectl drain` if it is used on the Node where the only remaining cert-manager
      // Pod is currently running.
      //
      // Default: `false`
      withEnabled(enabled): { cainjector+: { podDisruptionBudget+: { enabled: enabled } } },
      // `maxUnavailable` configures the maximum unavailable pods for disruptions. It can either be set to
      // an integer (e.g., 1) or a percentage value (e.g., 25%).
      // Cannot be used if `minAvailable` is set.
      withMaxUnavailable(maxUnavailable): { cainjector+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // `minAvailable` configures the minimum available pods for disruptions. It can either be set to
      // an integer (e.g., 1) or a percentage value (e.g., 25%).
      // Cannot be used if `maxUnavailable` is set.
      withMinAvailable(minAvailable): { cainjector+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // This configures how to act with unhealthy pods during eviction. Note that this requires Kubernetes 1.31 or `PDBUnhealthyPodEvictionPolicy` feature gate enabled for the cluster to work.
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { cainjector+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    serviceAccount: {
      // Optional additional annotations to add to the cainjector's Service Account.
      withAnnotations(annotations): { cainjector+: { serviceAccount+: { annotations: annotations } } },
      // Optional additional annotations to add to the cainjector's Service Account.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { cainjector+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for a Service Account.
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { cainjector+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a service account should be created.
      //
      // Default: `true`
      withCreate(create): { cainjector+: { serviceAccount+: { create: create } } },
      // Optional additional labels to add to the cainjector's Service Account.
      withLabels(labels): { cainjector+: { serviceAccount+: { labels: labels } } },
      // Optional additional labels to add to the cainjector's Service Account.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { cainjector+: { serviceAccount+: { labels+: labels } } },
      // The name of the service account to use.
      // If not set and create is true, a name is generated using the fullname template
      withName(name): { cainjector+: { serviceAccount+: { name: name } } },
    },
    // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
    //
    // For example:
    // affinity:
    //   nodeAffinity:
    //    requiredDuringSchedulingIgnoredDuringExecution:
    //      nodeSelectorTerms:
    //      - matchExpressions:
    //        - key: foo.bar.com/role
    //          operator: In
    //          values:
    //          - master
    //
    // Default: `{}`
    withAffinity(affinity): { cainjector+: { affinity: affinity } },
    // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
    //
    // For example:
    // affinity:
    //   nodeAffinity:
    //    requiredDuringSchedulingIgnoredDuringExecution:
    //      nodeSelectorTerms:
    //      - matchExpressions:
    //        - key: foo.bar.com/role
    //          operator: In
    //          values:
    //          - master
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { cainjector+: { affinity+: affinity } },
    // Automounting API credentials for a particular pod.
    withAutomountServiceAccountToken(automountServiceAccountToken): { cainjector+: { automountServiceAccountToken: automountServiceAccountToken } },
    // This is used to configure options for the cainjector pod. It allows setting options that are usually provided via flags.
    //
    // If `apiVersion` and `kind` are unspecified they default to the current latest version (currently `cainjector.config.cert-manager.io/v1alpha1`). You can pin the version by specifying the `apiVersion` yourself.
    //
    // For example:
    // apiVersion: cainjector.config.cert-manager.io/v1alpha1
    // kind: CAInjectorConfiguration
    // logging:
    //  verbosity: 2
    //  format: text
    // leaderElectionConfig:
    //  namespace: kube-system
    // # Configure the metrics server for TLS
    // # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
    // metricsTLSConfig:
    //   dynamic:
    //     secretNamespace: "cert-manager"
    //     secretName: "cert-manager-metrics-ca"
    //     dnsNames:
    //     - cert-manager-metrics
    //
    // Default: `{}`
    withConfig(config): { cainjector+: { config: config } },
    // This is used to configure options for the cainjector pod. It allows setting options that are usually provided via flags.
    //
    // If `apiVersion` and `kind` are unspecified they default to the current latest version (currently `cainjector.config.cert-manager.io/v1alpha1`). You can pin the version by specifying the `apiVersion` yourself.
    //
    // For example:
    // apiVersion: cainjector.config.cert-manager.io/v1alpha1
    // kind: CAInjectorConfiguration
    // logging:
    //  verbosity: 2
    //  format: text
    // leaderElectionConfig:
    //  namespace: kube-system
    // # Configure the metrics server for TLS
    // # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
    // metricsTLSConfig:
    //   dynamic:
    //     secretNamespace: "cert-manager"
    //     secretName: "cert-manager-metrics-ca"
    //     dnsNames:
    //     - cert-manager-metrics
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { cainjector+: { config+: config } },
    // Container Security Context to be set on the cainjector component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
    withContainerSecurityContext(containerSecurityContext): { cainjector+: { containerSecurityContext: containerSecurityContext } },
    // Container Security Context to be set on the cainjector component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { cainjector+: { containerSecurityContext+: containerSecurityContext } },
    // Optional additional annotations to add to the cainjector Deployment.
    withDeploymentAnnotations(deploymentAnnotations): { cainjector+: { deploymentAnnotations: deploymentAnnotations } },
    // Optional additional annotations to add to the cainjector Deployment.
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { cainjector+: { deploymentAnnotations+: deploymentAnnotations } },
    // enableServiceLinks indicates whether information about services should be injected into the pod's environment variables, matching the syntax of Docker links.
    //
    // Default: `false`
    withEnableServiceLinks(enableServiceLinks): { cainjector+: { enableServiceLinks: enableServiceLinks } },
    // Create the CA Injector deployment
    //
    // Default: `true`
    withEnabled(enabled): { cainjector+: { enabled: enabled } },
    // Additional command line flags to pass to cert-manager cainjector binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-cainjector:<version> --help`.
    //
    // Default: `[]`
    withExtraArgs(extraArgs): { cainjector+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line flags to pass to cert-manager cainjector binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-cainjector:<version> --help`.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { cainjector+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional environment variables to pass to cert-manager cainjector binary.
    // For example:
    // extraEnv:
    // - name: SOME_VAR
    //   value: 'some value'
    //
    // Default: `[]`
    withExtraEnv(extraEnv): { cainjector+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Additional environment variables to pass to cert-manager cainjector binary.
    // For example:
    // extraEnv:
    // - name: SOME_VAR
    //   value: 'some value'
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { cainjector+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Comma separated list of feature gates that should be enabled on the cainjector pod.
    //
    // Default: `""`
    withFeatureGates(featureGates): { cainjector+: { featureGates: featureGates } },
    withImage(image): { cainjector+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { cainjector+: { image+: image } },
    withNetworkPolicy(networkPolicy): { cainjector+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { cainjector+: { networkPolicy+: networkPolicy } },
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
    //
    // Default: `{"kubernetes.io/os":"linux"}`
    withNodeSelector(nodeSelector): { cainjector+: { nodeSelector: nodeSelector } },
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
    //
    // Default: `{"kubernetes.io/os":"linux"}`
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { cainjector+: { nodeSelector+: nodeSelector } },
    // Optional additional annotations to add to the cainjector Pods.
    withPodAnnotations(podAnnotations): { cainjector+: { podAnnotations: podAnnotations } },
    // Optional additional annotations to add to the cainjector Pods.
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { cainjector+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { cainjector+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { cainjector+: { podDisruptionBudget+: podDisruptionBudget } },
    // Optional additional labels to add to the CA Injector Pods.
    //
    // Default: `{}`
    withPodLabels(podLabels): { cainjector+: { podLabels: podLabels } },
    // Optional additional labels to add to the CA Injector Pods.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { cainjector+: { podLabels+: podLabels } },
    // The number of replicas of the cert-manager cainjector to run.
    //
    // The default is 1, but in production set this to 2 or 3 to provide high availability.
    //
    // If `replicas > 1`, consider setting `cainjector.podDisruptionBudget.enabled=true`.
    //
    // Note that cert-manager uses leader election to ensure that there can only be a single instance active at a time.
    //
    // Default: `1`
    withReplicaCount(replicaCount): { cainjector+: { replicaCount: replicaCount } },
    // Resources to provide to the cert-manager cainjector pod.
    //
    // For example:
    // requests:
    //   cpu: 10m
    //   memory: 32Mi
    // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
    //
    // Default: `{}`
    withResources(resources): { cainjector+: { resources: resources } },
    // Resources to provide to the cert-manager cainjector pod.
    //
    // For example:
    // requests:
    //   cpu: 10m
    //   memory: 32Mi
    // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { cainjector+: { resources+: resources } },
    // A Kubernetes Runtime Class to apply to ACME HTTP01 solver pods, if required. For more information, see [Runtime Class](https://kubernetes.io/docs/concepts/containers/).
    //
    // For example:
    // runtimeClassName: gvisor
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { cainjector+: { runtimeClassName: runtimeClassName } },
    // Pod Security Context to be set on the cainjector component Pod. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
    withSecurityContext(securityContext): { cainjector+: { securityContext: securityContext } },
    // Pod Security Context to be set on the cainjector component Pod. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { cainjector+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { cainjector+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { cainjector+: { serviceAccount+: serviceAccount } },
    // Optional additional annotations to add to the cainjector metrics Service.
    withServiceAnnotations(serviceAnnotations): { cainjector+: { serviceAnnotations: serviceAnnotations } },
    // Optional additional annotations to add to the cainjector metrics Service.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAnnotationsMixin(serviceAnnotations): { cainjector+: { serviceAnnotations+: serviceAnnotations } },
    // Optional additional labels to add to the CA Injector metrics Service.
    //
    // Default: `{}`
    withServiceLabels(serviceLabels): { cainjector+: { serviceLabels: serviceLabels } },
    // Optional additional labels to add to the CA Injector metrics Service.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withServiceLabelsMixin(serviceLabels): { cainjector+: { serviceLabels+: serviceLabels } },
    // Deployment update strategy for the cert-manager cainjector deployment. For more information, see the [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
    //
    // For example:
    // strategy:
    //   type: RollingUpdate
    //   rollingUpdate:
    //     maxSurge: 0
    //     maxUnavailable: 1
    //
    // Default: `{}`
    withStrategy(strategy): { cainjector+: { strategy: strategy } },
    // Deployment update strategy for the cert-manager cainjector deployment. For more information, see the [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
    //
    // For example:
    // strategy:
    //   type: RollingUpdate
    //   rollingUpdate:
    //     maxSurge: 0
    //     maxUnavailable: 1
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { cainjector+: { strategy+: strategy } },
    // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
    //
    // For example:
    // tolerations:
    // - key: foo.bar.com/role
    //   operator: Equal
    //   value: master
    //   effect: NoSchedule
    //
    // Default: `[]`
    withTolerations(tolerations): { cainjector+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
    //
    // For example:
    // tolerations:
    // - key: foo.bar.com/role
    //   operator: Equal
    //   value: master
    //   effect: NoSchedule
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { cainjector+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // A list of Kubernetes TopologySpreadConstraints, if required. For more information, see [Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
    //
    // For example:
    // topologySpreadConstraints:
    // - maxSkew: 2
    //   topologyKey: topology.kubernetes.io/zone
    //   whenUnsatisfiable: ScheduleAnyway
    //   labelSelector:
    //     matchLabels:
    //       app.kubernetes.io/instance: cert-manager
    //       app.kubernetes.io/component: controller
    //
    // Default: `[]`
    withTopologySpreadConstraints(topologySpreadConstraints): { cainjector+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // A list of Kubernetes TopologySpreadConstraints, if required. For more information, see [Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
    //
    // For example:
    // topologySpreadConstraints:
    // - maxSkew: 2
    //   topologyKey: topology.kubernetes.io/zone
    //   whenUnsatisfiable: ScheduleAnyway
    //   labelSelector:
    //     matchLabels:
    //       app.kubernetes.io/instance: cert-manager
    //       app.kubernetes.io/component: controller
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { cainjector+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volume mounts to add to the cert-manager controller container.
    //
    // Default: `[]`
    withVolumeMounts(volumeMounts): { cainjector+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volume mounts to add to the cert-manager controller container.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { cainjector+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to add to the cert-manager controller pod.
    //
    // Default: `[]`
    withVolumes(volumes): { cainjector+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to add to the cert-manager controller pod.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { cainjector+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  crds: {
    // This option decides if the CRDs should be installed as part of the Helm installation.
    //
    // Default: `false`
    withEnabled(enabled): { crds+: { enabled: enabled } },
    // This option makes it so that the "helm.sh/resource-policy": keep annotation is added to the CRD. This will prevent Helm from uninstalling the CRD when the Helm release is uninstalled. WARNING: when the CRDs are removed, all cert-manager custom resources
    // (Certificates, Issuers, ...) will be removed too by the garbage collector.
    //
    // Default: `true`
    withKeep(keep): { crds+: { keep: keep } },
  },
  externalIssuers: {
    // Install the external vault-issuer (https://github.com/cert-manager/vault-issuer) and disable the in-tree Vault issuer controllers.
    //
    // This option is experimental. vault-issuer is not yet ready for production use, and this option may change or be removed in a future release.
    //
    // Default: `false`
    withVault(vault): { externalIssuers+: { vault: vault } },
  },
  // Global values shared across all (sub)charts
  global: {
    leaderElection: {
      // The duration that non-leader candidates will wait after observing a leadership renewal until attempting to acquire leadership of a led but unrenewed leader slot. This is effectively the maximum duration that a leader can be stopped before it is replaced by another candidate.
      withLeaseDuration(leaseDuration): { global+: { leaderElection+: { leaseDuration: leaseDuration } } },
      // Override the namespace used for the leader election lease.
      //
      // Default: `"kube-system"`
      withNamespace(namespace): { global+: { leaderElection+: { namespace: namespace } } },
      // The interval between attempts by the acting master to renew a leadership slot before it stops leading. This must be less than or equal to the lease duration.
      withRenewDeadline(renewDeadline): { global+: { leaderElection+: { renewDeadline: renewDeadline } } },
      // The duration the clients should wait between attempting acquisition and renewal of a leadership.
      withRetryPeriod(retryPeriod): { global+: { leaderElection+: { retryPeriod: retryPeriod } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    podSecurityPolicy: {
      // Create PodSecurityPolicy for cert-manager.
      //
      // Note that PodSecurityPolicy was deprecated in Kubernetes 1.21 and removed in Kubernetes 1.25.
      //
      // Default: `false`
      withEnabled(enabled): { global+: { podSecurityPolicy+: { enabled: enabled } } },
      // Configure the PodSecurityPolicy to use AppArmor.
      //
      // Default: `true`
      withUseAppArmor(useAppArmor): { global+: { podSecurityPolicy+: { useAppArmor: useAppArmor } } },
    },
    rbac: {
      // Aggregate ClusterRoles to Kubernetes default user-facing roles. For more information, see [User-facing roles](https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles).
      //
      // Default: `true`
      withAggregateClusterRoles(aggregateClusterRoles): { global+: { rbac+: { aggregateClusterRoles: aggregateClusterRoles } } },
      // Create required ClusterRoles and ClusterRoleBindings for cert-manager.
      //
      // Default: `true`
      withCreate(create): { global+: { rbac+: { create: create } } },
    },
    // Labels to apply to all resources.
    // These labels are also applied to dynamically-created ACME HTTP01 solver resources
    // (pods, services, ingresses, or Gateway API HTTPRoutes).
    // The following ACME identity label keys are reserved and will be silently ignored on dynamically-created resources: acme.cert-manager.io/http-domain, acme.cert-manager.io/http-token, acme.cert-manager.io/http01-solver. For per-Issuer-specific labels, use the HTTP01 ingress solver podTemplate and ingressTemplate fields for pod/ingress resources, or the gatewayHTTPRoute solver labels field for Gateway API HTTPRoute resources. These override the chart's own labels but not podLabels, serviceLabels or serviceAccount.labels, and cannot change the selector labels on the Pods or on the Services the ServiceMonitor selects.
    //
    // Default: `{}`
    withCommonLabels(commonLabels): { global+: { commonLabels: commonLabels } },
    // Labels to apply to all resources.
    // These labels are also applied to dynamically-created ACME HTTP01 solver resources
    // (pods, services, ingresses, or Gateway API HTTPRoutes).
    // The following ACME identity label keys are reserved and will be silently ignored on dynamically-created resources: acme.cert-manager.io/http-domain, acme.cert-manager.io/http-token, acme.cert-manager.io/http01-solver. For per-Issuer-specific labels, use the HTTP01 ingress solver podTemplate and ingressTemplate fields for pod/ingress resources, or the gatewayHTTPRoute solver labels field for Gateway API HTTPRoute resources. These override the chart's own labels but not podLabels, serviceLabels or serviceAccount.labels, and cannot change the selector labels on the Pods or on the Services the ServiceMonitor selects.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withCommonLabelsMixin(commonLabels): { global+: { commonLabels+: commonLabels } },
    // Set all pods to run in a user namespace without host access. Experimental: may be removed once the Kubernetes User Namespaces feature is GA.
    //
    // Requirements:
    //   - Kubernetes ≥ 1.33, or
    //   - Kubernetes 1.27–1.32 with UserNamespacesSupport feature gate enabled.
    //
    // Set to false to run pods in a user namespace without host access.
    //
    // See [limitations](https://kubernetes.io/docs/concepts/workloads/pods/user-namespaces/#limitations) for details.
    withHostUsers(hostUsers): { global+: { hostUsers: hostUsers } },
    // Reference to one or more secrets to be used when pulling images. For more information, see [Pull an Image from a Private Registry](https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/).
    //
    // For example:
    // imagePullSecrets:
    //   - name: "image-pull-secret"
    //
    // Default: `[]`
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Reference to one or more secrets to be used when pulling images. For more information, see [Pull an Image from a Private Registry](https://kubernetes.io/docs/tasks/configure-pod-container/pull-image-private-registry/).
    //
    // For example:
    // imagePullSecrets:
    //   - name: "image-pull-secret"
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withLeaderElection(leaderElection): { global+: { leaderElection: leaderElection } },
    // **Note:** This function merges passed data with existing values
    withLeaderElectionMixin(leaderElection): { global+: { leaderElection+: leaderElection } },
    // Set the verbosity of cert-manager. A range of 0 - 6, with 6 being the most verbose.
    //
    // Default: `2`
    withLogLevel(logLevel): { global+: { logLevel: logLevel } },
    // Global node selector
    //
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // If a component-specific nodeSelector is also set, it will be merged and take precedence.
    //
    // Default: `{}`
    withNodeSelector(nodeSelector): { global+: { nodeSelector: nodeSelector } },
    // Global node selector
    //
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // If a component-specific nodeSelector is also set, it will be merged and take precedence.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { global+: { nodeSelector+: nodeSelector } },
    withPodSecurityPolicy(podSecurityPolicy): { global+: { podSecurityPolicy: podSecurityPolicy } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityPolicyMixin(podSecurityPolicy): { global+: { podSecurityPolicy+: podSecurityPolicy } },
    // The optional priority class to be used for the cert-manager pods.
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { global+: { priorityClassName: priorityClassName } },
    withRbac(rbac): { global+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { global+: { rbac+: rbac } },
    // The number of old ReplicaSets to retain to allow rollback (if not set, the default Kubernetes value is set to 10).
    withRevisionHistoryLimit(revisionHistoryLimit): { global+: { revisionHistoryLimit: revisionHistoryLimit } },
    // A Kubernetes Runtime Class to apply to ACME HTTP01 solver pods, if required. For more information, see [Runtime Class](https://kubernetes.io/docs/concepts/containers/).
    //
    // For example:
    // runtimeClassName: gvisor
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { global+: { runtimeClassName: runtimeClassName } },
  },
  image: {
    // Setting a digest pins the image. If a tag is also set, the rendered reference will include both ("image:tag@digest"), though only the digest will be used for pulling.
    withDigest(digest): { image+: { digest: digest } },
    // The image name for the cert-manager controller.
    // This is used (together with `imageRegistry` and `imageNamespace`) to construct the full image reference.
    //
    // Default: `"cert-manager-controller"`
    withName(name): { image+: { name: name } },
    // Kubernetes imagePullPolicy on Deployment.
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Deprecated: per-component registry prefix.
    //
    // If set, this value is *prepended* to the image repository that the chart would otherwise render. This applies both when `image.repository` is set and when the repository is computed from
    // `imageRegistry` + `imageNamespace` + `image.name`.
    //
    // This can produce "double registry" style references such as `legacy.example.io/quay.io/jetstack/...`. Prefer using the global `imageRegistry`/`imageNamespace` values.
    withRegistry(registry): { image+: { registry: registry } },
    // Full repository override (takes precedence over `imageRegistry`, `imageNamespace`, and `image.name`).
    // Example: quay.io/jetstack/cert-manager-controller
    //
    // Default: `""`
    withRepository(repository): { image+: { repository: repository } },
    // Override the image tag to deploy by setting this variable. If no value is set, the chart's appVersion is used.
    withTag(tag): { image+: { tag: tag } },
  },
  ingressShim: {
    // Optional default issuer group to use for ingress resources.
    withDefaultIssuerGroup(defaultIssuerGroup): { ingressShim+: { defaultIssuerGroup: defaultIssuerGroup } },
    // Optional default issuer kind to use for ingress resources.
    withDefaultIssuerKind(defaultIssuerKind): { ingressShim+: { defaultIssuerKind: defaultIssuerKind } },
    // Optional default issuer to use for ingress resources.
    withDefaultIssuerName(defaultIssuerName): { ingressShim+: { defaultIssuerName: defaultIssuerName } },
  },
  // Transforms each element using the function f.
  mapApproveSignerNames(f): { approveSignerNames: std.map(f, super.approveSignerNames) },
  // Transforms each element using the function f.
  mapExtraArgs(f): { extraArgs: std.map(f, super.extraArgs) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraEnv(f): { extraEnv: std.map(f, super.extraEnv) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapServiceIPFamilies(f): { serviceIPFamilies: std.map(f, super.serviceIPFamilies) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  // Transforms each element using the function f.
  mapVolumeMounts(f): { volumeMounts: std.map(f, super.volumeMounts) },
  // Transforms each element using the function f.
  mapVolumes(f): { volumes: std.map(f, super.volumes) },
  networkPolicy: {
    // Transforms each element using the function f.
    mapEgress(f): { networkPolicy+: { egress: std.map(f, super.egress) } },
    // Transforms each element using the function f.
    mapIngress(f): { networkPolicy+: { ingress: std.map(f, super.ingress) } },
    // Egress rule for the cert-manager network policy. By default, it allows all outbound traffic to ports 80 and 443, as well as DNS ports.
    //
    // Default: `[{"ports":[{"port":80,"protocol":"TCP"},{"port":443,"protocol":"TCP"},{"port":53,"protocol":"TCP"},{"port":53,"protocol"...`
    withEgress(egress): { networkPolicy+: { egress: if std.isArray(v=egress) then egress else [egress] } },
    // Egress rule for the cert-manager network policy. By default, it allows all outbound traffic to ports 80 and 443, as well as DNS ports.
    //
    // Default: `[{"ports":[{"port":80,"protocol":"TCP"},{"port":443,"protocol":"TCP"},{"port":53,"protocol":"TCP"},{"port":53,"protocol"...`
    //
    // **Note:** This function appends passed data to existing values
    withEgressMixin(egress): { networkPolicy+: { egress+: if std.isArray(v=egress) then egress else [egress] } },
    // Create network policies for cert-manager.
    //
    // Default: `false`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // Ingress rule for the cert-manager network policy.
    // By default all pods are allowed access to:
    //   http-metrics and http-healthz ports
    //
    // Default: `[{"ports":[{"port":"http-metrics","protocol":"TCP"},{"port":"http-healthz","protocol":"TCP"}]}]`
    withIngress(ingress): { networkPolicy+: { ingress: if std.isArray(v=ingress) then ingress else [ingress] } },
    // Ingress rule for the cert-manager network policy.
    // By default all pods are allowed access to:
    //   http-metrics and http-healthz ports
    //
    // Default: `[{"ports":[{"port":"http-metrics","protocol":"TCP"},{"port":"http-healthz","protocol":"TCP"}]}]`
    //
    // **Note:** This function appends passed data to existing values
    withIngressMixin(ingress): { networkPolicy+: { ingress+: if std.isArray(v=ingress) then ingress else [ingress] } },
  },
  podDisruptionBudget: {
    // Enable or disable the PodDisruptionBudget resource.
    //
    // This prevents downtime during voluntary disruptions such as during a Node upgrade. For example, the PodDisruptionBudget will block `kubectl drain` if it is used on the Node where the only remaining cert-manager
    // Pod is currently running.
    //
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // This configures the maximum unavailable pods for disruptions. It can either be set to an integer (e.g., 1) or a percentage value (e.g., 25%). it cannot be used if `minAvailable` is set.
    withMaxUnavailable(maxUnavailable): { podDisruptionBudget+: { maxUnavailable: maxUnavailable } },
    // This configures the minimum available pods for disruptions. It can either be set to an integer (e.g., 1) or a percentage value (e.g., 25%).
    // It cannot be used if `maxUnavailable` is set.
    withMinAvailable(minAvailable): { podDisruptionBudget+: { minAvailable: minAvailable } },
    // This configures how to act with unhealthy pods during eviction. Note that this requires Kubernetes 1.31 or `PDBUnhealthyPodEvictionPolicy` feature gate enabled for the cluster to work.
    withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } },
  },
  prometheus: {
    podmonitor: {
      // Additional annotations to add to the PodMonitor.
      //
      // Default: `{}`
      withAnnotations(annotations): { prometheus+: { podmonitor+: { annotations: annotations } } },
      // Additional annotations to add to the PodMonitor.
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { prometheus+: { podmonitor+: { annotations+: annotations } } },
      // Create a PodMonitor to add cert-manager to Prometheus.
      //
      // Default: `false`
      withEnabled(enabled): { prometheus+: { podmonitor+: { enabled: enabled } } },
      // EndpointAdditionalProperties allows setting additional properties on the endpoint such as relabelings, metricRelabelings etc.
      //
      // For example:
      // endpointAdditionalProperties:
      //  relabelings:
      //  - action: replace
      //    sourceLabels:
      //    - __meta_kubernetes_pod_node_name
      //    targetLabel: instance
      //  # Configure the PodMonitor for TLS connections
      //  # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
      //  scheme: https
      //  tlsConfig:
      //    serverName: cert-manager-metrics
      //    ca:
      //      secret:
      //        name: cert-manager-metrics-ca
      //        key: "tls.crt"
      //
      // Default: `{}`
      withEndpointAdditionalProperties(endpointAdditionalProperties): { prometheus+: { podmonitor+: { endpointAdditionalProperties: endpointAdditionalProperties } } },
      // EndpointAdditionalProperties allows setting additional properties on the endpoint such as relabelings, metricRelabelings etc.
      //
      // For example:
      // endpointAdditionalProperties:
      //  relabelings:
      //  - action: replace
      //    sourceLabels:
      //    - __meta_kubernetes_pod_node_name
      //    targetLabel: instance
      //  # Configure the PodMonitor for TLS connections
      //  # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
      //  scheme: https
      //  tlsConfig:
      //    serverName: cert-manager-metrics
      //    ca:
      //      secret:
      //        name: cert-manager-metrics-ca
      //        key: "tls.crt"
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withEndpointAdditionalPropertiesMixin(endpointAdditionalProperties): { prometheus+: { podmonitor+: { endpointAdditionalProperties+: endpointAdditionalProperties } } },
      // Keep labels from scraped data, overriding server-side labels.
      //
      // Default: `false`
      withHonorLabels(honorLabels): { prometheus+: { podmonitor+: { honorLabels: honorLabels } } },
      // The interval to scrape metrics.
      //
      // Default: `"60s"`
      withInterval(interval): { prometheus+: { podmonitor+: { interval: interval } } },
      // Additional labels to add to the PodMonitor.
      //
      // Default: `{}`
      withLabels(labels): { prometheus+: { podmonitor+: { labels: labels } } },
      // Additional labels to add to the PodMonitor.
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { prometheus+: { podmonitor+: { labels+: labels } } },
      // The namespace that the pod monitor should live in, defaults to the cert-manager namespace.
      withNamespace(namespace): { prometheus+: { podmonitor+: { namespace: namespace } } },
      // Specifies the `prometheus` label on the created PodMonitor. This is used when different Prometheus instances have label selectors matching different PodMonitors.
      //
      // Default: `"default"`
      withPrometheusInstance(prometheusInstance): { prometheus+: { podmonitor+: { prometheusInstance: prometheusInstance } } },
      // The timeout before a metrics scrape fails.
      //
      // Default: `"30s"`
      withScrapeTimeout(scrapeTimeout): { prometheus+: { podmonitor+: { scrapeTimeout: scrapeTimeout } } },
    },
    servicemonitor: {
      // Additional annotations to add to the ServiceMonitor.
      //
      // Default: `{}`
      withAnnotations(annotations): { prometheus+: { servicemonitor+: { annotations: annotations } } },
      // Additional annotations to add to the ServiceMonitor.
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { prometheus+: { servicemonitor+: { annotations+: annotations } } },
      // Create a ServiceMonitor to add cert-manager to Prometheus.
      //
      // Default: `false`
      withEnabled(enabled): { prometheus+: { servicemonitor+: { enabled: enabled } } },
      // EndpointAdditionalProperties allows setting additional properties on the endpoint such as relabelings, metricRelabelings etc.
      //
      // For example:
      // endpointAdditionalProperties:
      //  relabelings:
      //  - action: replace
      //    sourceLabels:
      //    - __meta_kubernetes_pod_node_name
      //    targetLabel: instance
      //
      // Default: `{}`
      withEndpointAdditionalProperties(endpointAdditionalProperties): { prometheus+: { servicemonitor+: { endpointAdditionalProperties: endpointAdditionalProperties } } },
      // EndpointAdditionalProperties allows setting additional properties on the endpoint such as relabelings, metricRelabelings etc.
      //
      // For example:
      // endpointAdditionalProperties:
      //  relabelings:
      //  - action: replace
      //    sourceLabels:
      //    - __meta_kubernetes_pod_node_name
      //    targetLabel: instance
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withEndpointAdditionalPropertiesMixin(endpointAdditionalProperties): { prometheus+: { servicemonitor+: { endpointAdditionalProperties+: endpointAdditionalProperties } } },
      // Keep labels from scraped data, overriding server-side labels.
      //
      // Default: `false`
      withHonorLabels(honorLabels): { prometheus+: { servicemonitor+: { honorLabels: honorLabels } } },
      // The interval to scrape metrics.
      //
      // Default: `"60s"`
      withInterval(interval): { prometheus+: { servicemonitor+: { interval: interval } } },
      // Additional labels to add to the ServiceMonitor.
      //
      // Default: `{}`
      withLabels(labels): { prometheus+: { servicemonitor+: { labels: labels } } },
      // Additional labels to add to the ServiceMonitor.
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { prometheus+: { servicemonitor+: { labels+: labels } } },
      // The namespace that the service monitor should live in, defaults to the cert-manager namespace.
      withNamespace(namespace): { prometheus+: { servicemonitor+: { namespace: namespace } } },
      // Specifies the `prometheus` label on the created ServiceMonitor. This is used when different Prometheus instances have label selectors matching different ServiceMonitors.
      //
      // Default: `"default"`
      withPrometheusInstance(prometheusInstance): { prometheus+: { servicemonitor+: { prometheusInstance: prometheusInstance } } },
      // The timeout before a metrics scrape fails.
      //
      // Default: `"30s"`
      withScrapeTimeout(scrapeTimeout): { prometheus+: { servicemonitor+: { scrapeTimeout: scrapeTimeout } } },
    },
    // Enable Prometheus monitoring for the cert-manager controller and webhook. If you use the Prometheus Operator, set prometheus.podmonitor.enabled or prometheus.servicemonitor.enabled, to create a PodMonitor or a
    // ServiceMonitor resource.
    // Otherwise, 'prometheus.io' annotations are added to the cert-manager and cert-manager-webhook Deployments. Note that you cannot enable both PodMonitor and ServiceMonitor as they are mutually exclusive. Enabling both will result in an error.
    //
    // Default: `true`
    withEnabled(enabled): { prometheus+: { enabled: enabled } },
    withPodmonitor(podmonitor): { prometheus+: { podmonitor: podmonitor } },
    // **Note:** This function merges passed data with existing values
    withPodmonitorMixin(podmonitor): { prometheus+: { podmonitor+: podmonitor } },
    withServicemonitor(servicemonitor): { prometheus+: { servicemonitor: servicemonitor } },
    // **Note:** This function merges passed data with existing values
    withServicemonitorMixin(servicemonitor): { prometheus+: { servicemonitor+: servicemonitor } },
  },
  serviceAccount: {
    // Optional additional annotations to add to the controller's Service Account. Templates are allowed for both keys and values.
    // Example using templating:
    // annotations:
    //   "{{ .Chart.Name }}-helm-chart/version": "{{ .Chart.Version }}"
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Optional additional annotations to add to the controller's Service Account. Templates are allowed for both keys and values.
    // Example using templating:
    // annotations:
    //   "{{ .Chart.Name }}-helm-chart/version": "{{ .Chart.Version }}"
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Automount API credentials for a Service Account.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Specifies whether a service account should be created.
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Optional additional labels to add to the controller's Service Account.
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // Optional additional labels to add to the controller's Service Account.
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    // The name of the service account to use.
    // If not set and create is true, a name is generated using the fullname template.
    withName(name): { serviceAccount+: { name: name } },
  },
  startupapicheck: {
    image: {
      // Setting a digest pins the image. If a tag is also set, the rendered reference will include both ("image:tag@digest"), though only the digest will be used for pulling.
      withDigest(digest): { startupapicheck+: { image+: { digest: digest } } },
      // The image name for the cert-manager startupapicheck.
      //
      // Default: `"cert-manager-startupapicheck"`
      withName(name): { startupapicheck+: { image+: { name: name } } },
      // Kubernetes imagePullPolicy on Deployment.
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { startupapicheck+: { image+: { pullPolicy: pullPolicy } } },
      // Deprecated: per-component registry prefix.
      //
      // If set, this value is *prepended* to the image repository that the chart would otherwise render. This applies both when `startupapicheck.image.repository` is set and when the repository is computed from
      // `imageRegistry` + `imageNamespace` + `startupapicheck.image.name`.
      //
      // This can produce "double registry" style references such as `legacy.example.io/quay.io/jetstack/...`. Prefer using the global `imageRegistry`/`imageNamespace` values.
      withRegistry(registry): { startupapicheck+: { image+: { registry: registry } } },
      // Full repository override (takes precedence over `imageRegistry`, `imageNamespace`, and `startupapicheck.image.name`).
      //
      // Default: `""`
      withRepository(repository): { startupapicheck+: { image+: { repository: repository } } },
      // Override the image tag to deploy by setting this variable. If no value is set, the chart's appVersion is used.
      withTag(tag): { startupapicheck+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { startupapicheck+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { startupapicheck+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapTolerations(f): { startupapicheck+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { startupapicheck+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { startupapicheck+: { volumes: std.map(f, super.volumes) } },
    rbac: {
      // annotations for the startup API Check job RBAC and PSP resources.
      //
      // Default: `{"helm.sh/hook":"post-install","helm.sh/hook-delete-policy":"before-hook-creation,hook-succeeded","helm.sh/hook-weight":...`
      withAnnotations(annotations): { startupapicheck+: { rbac+: { annotations: annotations } } },
      // annotations for the startup API Check job RBAC and PSP resources.
      //
      // Default: `{"helm.sh/hook":"post-install","helm.sh/hook-delete-policy":"before-hook-creation,hook-succeeded","helm.sh/hook-weight":...`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { startupapicheck+: { rbac+: { annotations+: annotations } } },
    },
    serviceAccount: {
      // Optional additional annotations to add to the Job's Service Account.
      //
      // Default: `{"helm.sh/hook":"post-install","helm.sh/hook-delete-policy":"before-hook-creation,hook-succeeded","helm.sh/hook-weight":...`
      withAnnotations(annotations): { startupapicheck+: { serviceAccount+: { annotations: annotations } } },
      // Optional additional annotations to add to the Job's Service Account.
      //
      // Default: `{"helm.sh/hook":"post-install","helm.sh/hook-delete-policy":"before-hook-creation,hook-succeeded","helm.sh/hook-weight":...`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { startupapicheck+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for a Service Account.
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { startupapicheck+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a service account should be created.
      //
      // Default: `true`
      withCreate(create): { startupapicheck+: { serviceAccount+: { create: create } } },
      // Optional additional labels to add to the startupapicheck's Service Account.
      withLabels(labels): { startupapicheck+: { serviceAccount+: { labels: labels } } },
      // Optional additional labels to add to the startupapicheck's Service Account.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { startupapicheck+: { serviceAccount+: { labels+: labels } } },
      // The name of the service account to use.
      // If not set and create is true, a name is generated using the fullname template.
      withName(name): { startupapicheck+: { serviceAccount+: { name: name } } },
    },
    // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
    // For example:
    // affinity:
    //   nodeAffinity:
    //    requiredDuringSchedulingIgnoredDuringExecution:
    //      nodeSelectorTerms:
    //      - matchExpressions:
    //        - key: foo.bar.com/role
    //          operator: In
    //          values:
    //          - master
    //
    // Default: `{}`
    withAffinity(affinity): { startupapicheck+: { affinity: affinity } },
    // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
    // For example:
    // affinity:
    //   nodeAffinity:
    //    requiredDuringSchedulingIgnoredDuringExecution:
    //      nodeSelectorTerms:
    //      - matchExpressions:
    //        - key: foo.bar.com/role
    //          operator: In
    //          values:
    //          - master
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { startupapicheck+: { affinity+: affinity } },
    // Automounting API credentials for a particular pod.
    withAutomountServiceAccountToken(automountServiceAccountToken): { startupapicheck+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Job backoffLimit
    //
    // Default: `4`
    withBackoffLimit(backoffLimit): { startupapicheck+: { backoffLimit: backoffLimit } },
    // Container Security Context to be set on the controller component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
    withContainerSecurityContext(containerSecurityContext): { startupapicheck+: { containerSecurityContext: containerSecurityContext } },
    // Container Security Context to be set on the controller component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { startupapicheck+: { containerSecurityContext+: containerSecurityContext } },
    // enableServiceLinks indicates whether information about services should be injected into pod's environment variables, matching the syntax of Docker links.
    //
    // Default: `false`
    withEnableServiceLinks(enableServiceLinks): { startupapicheck+: { enableServiceLinks: enableServiceLinks } },
    // Enables the startup api check.
    //
    // Default: `true`
    withEnabled(enabled): { startupapicheck+: { enabled: enabled } },
    // Additional command line flags to pass to startupapicheck binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-startupapicheck:<version> --help`.
    //
    // Verbose logging is enabled by default so that if startupapicheck fails, you can know what exactly caused the failure. Verbose logs include details of the webhook URL, IP address and TCP connect errors for example.
    //
    // Default: `["-v"]`
    withExtraArgs(extraArgs): { startupapicheck+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line flags to pass to startupapicheck binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-startupapicheck:<version> --help`.
    //
    // Verbose logging is enabled by default so that if startupapicheck fails, you can know what exactly caused the failure. Verbose logs include details of the webhook URL, IP address and TCP connect errors for example.
    //
    // Default: `["-v"]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { startupapicheck+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional environment variables to pass to cert-manager startupapicheck binary.
    // For example:
    // extraEnv:
    // - name: SOME_VAR
    //   value: 'some value'
    //
    // Default: `[]`
    withExtraEnv(extraEnv): { startupapicheck+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Additional environment variables to pass to cert-manager startupapicheck binary.
    // For example:
    // extraEnv:
    // - name: SOME_VAR
    //   value: 'some value'
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { startupapicheck+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    withImage(image): { startupapicheck+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { startupapicheck+: { image+: image } },
    // Optional additional annotations to add to the startupapicheck Job.
    //
    // Default: `{"helm.sh/hook":"post-install","helm.sh/hook-delete-policy":"before-hook-creation,hook-succeeded","helm.sh/hook-weight":...`
    withJobAnnotations(jobAnnotations): { startupapicheck+: { jobAnnotations: jobAnnotations } },
    // Optional additional annotations to add to the startupapicheck Job.
    //
    // Default: `{"helm.sh/hook":"post-install","helm.sh/hook-delete-policy":"before-hook-creation,hook-succeeded","helm.sh/hook-weight":...`
    //
    // **Note:** This function merges passed data with existing values
    withJobAnnotationsMixin(jobAnnotations): { startupapicheck+: { jobAnnotations+: jobAnnotations } },
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
    //
    // Default: `{"kubernetes.io/os":"linux"}`
    withNodeSelector(nodeSelector): { startupapicheck+: { nodeSelector: nodeSelector } },
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
    //
    // Default: `{"kubernetes.io/os":"linux"}`
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { startupapicheck+: { nodeSelector+: nodeSelector } },
    // Optional additional annotations to add to the startupapicheck Pods.
    withPodAnnotations(podAnnotations): { startupapicheck+: { podAnnotations: podAnnotations } },
    // Optional additional annotations to add to the startupapicheck Pods.
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { startupapicheck+: { podAnnotations+: podAnnotations } },
    // Optional additional labels to add to the startupapicheck Pods.
    //
    // Default: `{}`
    withPodLabels(podLabels): { startupapicheck+: { podLabels: podLabels } },
    // Optional additional labels to add to the startupapicheck Pods.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { startupapicheck+: { podLabels+: podLabels } },
    withRbac(rbac): { startupapicheck+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { startupapicheck+: { rbac+: rbac } },
    // Resources to provide to the cert-manager startupapicheck pod.
    //
    // For example:
    // requests:
    //   cpu: 10m
    //   memory: 32Mi
    // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
    //
    // Default: `{}`
    withResources(resources): { startupapicheck+: { resources: resources } },
    // Resources to provide to the cert-manager startupapicheck pod.
    //
    // For example:
    // requests:
    //   cpu: 10m
    //   memory: 32Mi
    // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { startupapicheck+: { resources+: resources } },
    // A Kubernetes Runtime Class to apply to ACME HTTP01 solver pods, if required. For more information, see [Runtime Class](https://kubernetes.io/docs/concepts/containers/).
    //
    // For example:
    // runtimeClassName: gvisor
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { startupapicheck+: { runtimeClassName: runtimeClassName } },
    // Pod Security Context to be set on the startupapicheck component Pod. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
    withSecurityContext(securityContext): { startupapicheck+: { securityContext: securityContext } },
    // Pod Security Context to be set on the startupapicheck component Pod. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { startupapicheck+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { startupapicheck+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { startupapicheck+: { serviceAccount+: serviceAccount } },
    // Timeout for 'kubectl check api' command.
    //
    // Default: `"1m"`
    withTimeout(timeout): { startupapicheck+: { timeout: timeout } },
    // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
    //
    // For example:
    // tolerations:
    // - key: foo.bar.com/role
    //   operator: Equal
    //   value: master
    //   effect: NoSchedule
    //
    // Default: `[]`
    withTolerations(tolerations): { startupapicheck+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
    //
    // For example:
    // tolerations:
    // - key: foo.bar.com/role
    //   operator: Equal
    //   value: master
    //   effect: NoSchedule
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { startupapicheck+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Limits the lifetime of a Job that has finished execution (either Complete or Failed). If this field is set, once the Job finishes, it will be automatically cleaned up after ttlSecondsAfterFinished seconds. This is disabled by default (field is not set) to preserve backward compatibility and avoid issues with GitOps tools (e.g. Argo CD) that may attempt to reconcile or recreate Jobs after they are automatically deleted. For more information, see [Automatic Cleanup for Finished Jobs](https://kubernetes.io/docs/concepts/workloads/controllers/ttlafterfinished/).
    withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { startupapicheck+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } },
    // Additional volume mounts to add to the cert-manager controller container.
    //
    // Default: `[]`
    withVolumeMounts(volumeMounts): { startupapicheck+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volume mounts to add to the cert-manager controller container.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { startupapicheck+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to add to the cert-manager controller pod.
    //
    // Default: `[]`
    withVolumes(volumes): { startupapicheck+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to add to the cert-manager controller pod.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { startupapicheck+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  webhook: {
    image: {
      // Setting a digest pins the image. If a tag is also set, the rendered reference will include both ("image:tag@digest"), though only the digest will be used for pulling.
      withDigest(digest): { webhook+: { image+: { digest: digest } } },
      // The image name for the cert-manager webhook.
      //
      // Default: `"cert-manager-webhook"`
      withName(name): { webhook+: { image+: { name: name } } },
      // Kubernetes imagePullPolicy on Deployment.
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { webhook+: { image+: { pullPolicy: pullPolicy } } },
      // Deprecated: per-component registry prefix.
      //
      // If set, this value is *prepended* to the image repository that the chart would otherwise render. This applies both when `webhook.image.repository` is set and when the repository is computed from
      // `imageRegistry` + `imageNamespace` + `webhook.image.name`.
      //
      // This can produce "double registry" style references such as `legacy.example.io/quay.io/jetstack/...`. Prefer using the global `imageRegistry`/`imageNamespace` values.
      withRegistry(registry): { webhook+: { image+: { registry: registry } } },
      // Full repository override (takes precedence over `imageRegistry`, `imageNamespace`, and `webhook.image.name`).
      //
      // Default: `""`
      withRepository(repository): { webhook+: { image+: { repository: repository } } },
      // Override the image tag to deploy by setting this variable. If no value is set, the chart's appVersion will be used.
      withTag(tag): { webhook+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { webhook+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { webhook+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapServiceIPFamilies(f): { webhook+: { serviceIPFamilies: std.map(f, super.serviceIPFamilies) } },
    // Transforms each element using the function f.
    mapTolerations(f): { webhook+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { webhook+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { webhook+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { webhook+: { volumes: std.map(f, super.volumes) } },
    mutatingWebhookConfiguration: {
      // Configure spec.namespaceSelector for mutating webhooks.
      //
      // Default: `{}`
      withNamespaceSelector(namespaceSelector): { webhook+: { mutatingWebhookConfiguration+: { namespaceSelector: namespaceSelector } } },
      // Configure spec.namespaceSelector for mutating webhooks.
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withNamespaceSelectorMixin(namespaceSelector): { webhook+: { mutatingWebhookConfiguration+: { namespaceSelector+: namespaceSelector } } },
    },
    networkPolicy: {
      // Transforms each element using the function f.
      mapEgress(f): { webhook+: { networkPolicy+: { egress: std.map(f, super.egress) } } },
      // Transforms each element using the function f.
      mapIngress(f): { webhook+: { networkPolicy+: { ingress: std.map(f, super.ingress) } } },
      // Egress rule for the webhook network policy. By default, it allows all outbound traffic to ports 80 and 443, as well as DNS ports.
      //
      // Default: `[{"ports":[{"port":80,"protocol":"TCP"},{"port":443,"protocol":"TCP"},{"port":53,"protocol":"TCP"},{"port":53,"protocol"...`
      withEgress(egress): { webhook+: { networkPolicy+: { egress: if std.isArray(v=egress) then egress else [egress] } } },
      // Egress rule for the webhook network policy. By default, it allows all outbound traffic to ports 80 and 443, as well as DNS ports.
      //
      // Default: `[{"ports":[{"port":80,"protocol":"TCP"},{"port":443,"protocol":"TCP"},{"port":53,"protocol":"TCP"},{"port":53,"protocol"...`
      //
      // **Note:** This function appends passed data to existing values
      withEgressMixin(egress): { webhook+: { networkPolicy+: { egress+: if std.isArray(v=egress) then egress else [egress] } } },
      // Create network policies for the webhooks.
      //
      // Default: `false`
      withEnabled(enabled): { webhook+: { networkPolicy+: { enabled: enabled } } },
      // Ingress rule for the webhook network policy.
      // By default all pods are allowed access to:
      //   https, http-metrics, and http-healthz ports
      //
      // Default: `[{"ports":[{"port":"https","protocol":"TCP"},{"port":"healthcheck","protocol":"TCP"},{"port":"http-metrics","protocol":"...`
      withIngress(ingress): { webhook+: { networkPolicy+: { ingress: if std.isArray(v=ingress) then ingress else [ingress] } } },
      // Ingress rule for the webhook network policy.
      // By default all pods are allowed access to:
      //   https, http-metrics, and http-healthz ports
      //
      // Default: `[{"ports":[{"port":"https","protocol":"TCP"},{"port":"healthcheck","protocol":"TCP"},{"port":"http-metrics","protocol":"...`
      //
      // **Note:** This function appends passed data to existing values
      withIngressMixin(ingress): { webhook+: { networkPolicy+: { ingress+: if std.isArray(v=ingress) then ingress else [ingress] } } },
    },
    podDisruptionBudget: {
      // Enable or disable the PodDisruptionBudget resource.
      //
      // This prevents downtime during voluntary disruptions such as during a Node upgrade. For example, the PodDisruptionBudget will block `kubectl drain` if it is used on the Node where the only remaining cert-manager
      // Pod is currently running.
      //
      // Default: `false`
      withEnabled(enabled): { webhook+: { podDisruptionBudget+: { enabled: enabled } } },
      // This property configures the maximum unavailable pods for disruptions. Can either be set to an integer (e.g., 1) or a percentage value (e.g., 25%).
      // It cannot be used if `minAvailable` is set.
      withMaxUnavailable(maxUnavailable): { webhook+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
      // This property configures the minimum available pods for disruptions. Can either be set to an integer (e.g., 1) or a percentage value (e.g., 25%).
      // It cannot be used if `maxUnavailable` is set.
      withMinAvailable(minAvailable): { webhook+: { podDisruptionBudget+: { minAvailable: minAvailable } } },
      // This configures how to act with unhealthy pods during eviction. Note that this requires Kubernetes 1.31 or `PDBUnhealthyPodEvictionPolicy` feature gate enabled for the cluster to work.
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { webhook+: { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    serviceAccount: {
      // Optional additional annotations to add to the webhook's Service Account.
      withAnnotations(annotations): { webhook+: { serviceAccount+: { annotations: annotations } } },
      // Optional additional annotations to add to the webhook's Service Account.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { webhook+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for a Service Account.
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { webhook+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Specifies whether a service account should be created.
      //
      // Default: `true`
      withCreate(create): { webhook+: { serviceAccount+: { create: create } } },
      // Optional additional labels to add to the webhook's Service Account.
      withLabels(labels): { webhook+: { serviceAccount+: { labels: labels } } },
      // Optional additional labels to add to the webhook's Service Account.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { webhook+: { serviceAccount+: { labels+: labels } } },
      // The name of the service account to use.
      // If not set and create is true, a name is generated using the fullname template.
      withName(name): { webhook+: { serviceAccount+: { name: name } } },
    },
    validatingWebhookConfiguration: {
      // Configure spec.namespaceSelector for validating webhooks.
      //
      // Default: `{"matchExpressions":[{"key":"cert-manager.io/disable-validation","operator":"NotIn","values":["true"]}]}`
      withNamespaceSelector(namespaceSelector): { webhook+: { validatingWebhookConfiguration+: { namespaceSelector: namespaceSelector } } },
      // Configure spec.namespaceSelector for validating webhooks.
      //
      // Default: `{"matchExpressions":[{"key":"cert-manager.io/disable-validation","operator":"NotIn","values":["true"]}]}`
      //
      // **Note:** This function merges passed data with existing values
      withNamespaceSelectorMixin(namespaceSelector): { webhook+: { validatingWebhookConfiguration+: { namespaceSelector+: namespaceSelector } } },
    },
    // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
    //
    // For example:
    // affinity:
    //   nodeAffinity:
    //    requiredDuringSchedulingIgnoredDuringExecution:
    //      nodeSelectorTerms:
    //      - matchExpressions:
    //        - key: foo.bar.com/role
    //          operator: In
    //          values:
    //          - master
    //
    // Default: `{}`
    withAffinity(affinity): { webhook+: { affinity: affinity } },
    // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
    //
    // For example:
    // affinity:
    //   nodeAffinity:
    //    requiredDuringSchedulingIgnoredDuringExecution:
    //      nodeSelectorTerms:
    //      - matchExpressions:
    //        - key: foo.bar.com/role
    //          operator: In
    //          values:
    //          - master
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { webhook+: { affinity+: affinity } },
    // Subject names to verify for the client certificate. Multiple values may be supplied as a comma-separated list.
    //
    // Default: `""`
    withApiserverClientCertSubjects(apiserverClientCertSubjects): { webhook+: { apiserverClientCertSubjects: apiserverClientCertSubjects } },
    // Automounting API credentials for a particular pod.
    withAutomountServiceAccountToken(automountServiceAccountToken): { webhook+: { automountServiceAccountToken: automountServiceAccountToken } },
    // the client CA file to be used for verification
    //
    // Default: `""`
    withClientCAFile(clientCAFile): { webhook+: { clientCAFile: clientCAFile } },
    // This is used to configure options for the webhook pod. This allows setting options that would usually be provided using flags.
    //
    // If `apiVersion` and `kind` are unspecified they default to the current latest version (currently `webhook.config.cert-manager.io/v1alpha1`). You can pin the version by specifying the `apiVersion` yourself.
    //
    // For example:
    // apiVersion: webhook.config.cert-manager.io/v1alpha1
    // kind: WebhookConfiguration
    // # The port that the webhook listens on for requests.
    // # In GKE private clusters, by default Kubernetes apiservers are allowed to
    // # talk to the cluster nodes only on 443 and 10250. Configuring
    // # securePort: 10250 therefore will work out-of-the-box without needing to add firewall
    // # rules or requiring NET_BIND_SERVICE capabilities to bind port numbers < 1000.
    // # This should be uncommented and set as a default by the chart once
    // # the apiVersion of WebhookConfiguration graduates beyond v1alpha1.
    // securePort: 10250
    // # Configure the metrics server for TLS
    // # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
    // metricsTLSConfig:
    //   dynamic:
    //     secretNamespace: "cert-manager"
    //     secretName: "cert-manager-metrics-ca"
    //     dnsNames:
    //     - cert-manager-metrics
    // # Configure PEM size limits for certificate validation
    // # Useful for certificates with many DNS names (e.g., Istio gateways with 100+ DNS names)
    // pemSizeLimitsConfig:
    //   maxCertificateSize: 36500     # Maximum size in bytes for individual certificates (default: 36500)
    //   maxPrivateKeySize: 13000      # Maximum size in bytes for private keys (default: 13000)
    //   maxChainLength: 95000         # Maximum size in bytes for certificate chains (default: 95000)
    //   maxBundleSize: 330000         # Maximum size in bytes for certificate bundles (default: 330000)
    //
    // Default: `{}`
    withConfig(config): { webhook+: { config: config } },
    // This is used to configure options for the webhook pod. This allows setting options that would usually be provided using flags.
    //
    // If `apiVersion` and `kind` are unspecified they default to the current latest version (currently `webhook.config.cert-manager.io/v1alpha1`). You can pin the version by specifying the `apiVersion` yourself.
    //
    // For example:
    // apiVersion: webhook.config.cert-manager.io/v1alpha1
    // kind: WebhookConfiguration
    // # The port that the webhook listens on for requests.
    // # In GKE private clusters, by default Kubernetes apiservers are allowed to
    // # talk to the cluster nodes only on 443 and 10250. Configuring
    // # securePort: 10250 therefore will work out-of-the-box without needing to add firewall
    // # rules or requiring NET_BIND_SERVICE capabilities to bind port numbers < 1000.
    // # This should be uncommented and set as a default by the chart once
    // # the apiVersion of WebhookConfiguration graduates beyond v1alpha1.
    // securePort: 10250
    // # Configure the metrics server for TLS
    // # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
    // metricsTLSConfig:
    //   dynamic:
    //     secretNamespace: "cert-manager"
    //     secretName: "cert-manager-metrics-ca"
    //     dnsNames:
    //     - cert-manager-metrics
    // # Configure PEM size limits for certificate validation
    // # Useful for certificates with many DNS names (e.g., Istio gateways with 100+ DNS names)
    // pemSizeLimitsConfig:
    //   maxCertificateSize: 36500     # Maximum size in bytes for individual certificates (default: 36500)
    //   maxPrivateKeySize: 13000      # Maximum size in bytes for private keys (default: 13000)
    //   maxChainLength: 95000         # Maximum size in bytes for certificate chains (default: 95000)
    //   maxBundleSize: 330000         # Maximum size in bytes for certificate bundles (default: 330000)
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { webhook+: { config+: config } },
    // Container Security Context to be set on the webhook component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
    withContainerSecurityContext(containerSecurityContext): { webhook+: { containerSecurityContext: containerSecurityContext } },
    // Container Security Context to be set on the webhook component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { webhook+: { containerSecurityContext+: containerSecurityContext } },
    // Optional additional annotations to add to the webhook Deployment.
    withDeploymentAnnotations(deploymentAnnotations): { webhook+: { deploymentAnnotations: deploymentAnnotations } },
    // Optional additional annotations to add to the webhook Deployment.
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { webhook+: { deploymentAnnotations+: deploymentAnnotations } },
    // enableClientVerification turns on client verification of requests made to the webhook server
    //
    // Default: `false`
    withEnableClientVerification(enableClientVerification): { webhook+: { enableClientVerification: enableClientVerification } },
    // enableServiceLinks indicates whether information about services should be injected into the pod's environment variables, matching the syntax of Docker links.
    //
    // Default: `false`
    withEnableServiceLinks(enableServiceLinks): { webhook+: { enableServiceLinks: enableServiceLinks } },
    // Additional command line flags to pass to cert-manager webhook binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-webhook:<version> --help`.
    //
    // Default: `[]`
    withExtraArgs(extraArgs): { webhook+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line flags to pass to cert-manager webhook binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-webhook:<version> --help`.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { webhook+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional environment variables to pass to cert-manager webhook binary.
    // For example:
    // extraEnv:
    // - name: SOME_VAR
    //   value: 'some value'
    //
    // Default: `[]`
    withExtraEnv(extraEnv): { webhook+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Additional environment variables to pass to cert-manager webhook binary.
    // For example:
    // extraEnv:
    // - name: SOME_VAR
    //   value: 'some value'
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { webhook+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Comma separated list of feature gates that should be enabled on the webhook pod.
    //
    // Default: `""`
    withFeatureGates(featureGates): { webhook+: { featureGates: featureGates } },
    // Specifies if the webhook should be started in hostNetwork mode.
    //
    // Required for use in some managed kubernetes clusters (such as AWS EKS) with custom. CNI (such as calico), because control-plane managed by AWS cannot communicate with pods' IP CIDR and admission webhooks are not working
    //
    // Since the default port for the webhook conflicts with kubelet on the host network, `webhook.securePort` should be changed to an available port if running in hostNetwork mode.
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { webhook+: { hostNetwork: hostNetwork } },
    withImage(image): { webhook+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { webhook+: { image+: image } },
    // Liveness probe values.
    // For more information, see [Container probes](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#container-probes).
    //
    // Default: `{"failureThreshold":3,"initialDelaySeconds":60,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}`
    withLivenessProbe(livenessProbe): { webhook+: { livenessProbe: livenessProbe } },
    // Liveness probe values.
    // For more information, see [Container probes](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#container-probes).
    //
    // Default: `{"failureThreshold":3,"initialDelaySeconds":60,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1}`
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { webhook+: { livenessProbe+: livenessProbe } },
    // Specify the load balancer IP for the created service.
    withLoadBalancerIP(loadBalancerIP): { webhook+: { loadBalancerIP: loadBalancerIP } },
    withMutatingWebhookConfiguration(mutatingWebhookConfiguration): { webhook+: { mutatingWebhookConfiguration: mutatingWebhookConfiguration } },
    // Optional additional annotations to add to the webhook MutatingWebhookConfiguration.
    withMutatingWebhookConfigurationAnnotations(mutatingWebhookConfigurationAnnotations): { webhook+: { mutatingWebhookConfigurationAnnotations: mutatingWebhookConfigurationAnnotations } },
    // Optional additional annotations to add to the webhook MutatingWebhookConfiguration.
    //
    // **Note:** This function merges passed data with existing values
    withMutatingWebhookConfigurationAnnotationsMixin(mutatingWebhookConfigurationAnnotations): { webhook+: { mutatingWebhookConfigurationAnnotations+: mutatingWebhookConfigurationAnnotations } },
    // **Note:** This function merges passed data with existing values
    withMutatingWebhookConfigurationMixin(mutatingWebhookConfiguration): { webhook+: { mutatingWebhookConfiguration+: mutatingWebhookConfiguration } },
    withNetworkPolicy(networkPolicy): { webhook+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { webhook+: { networkPolicy+: networkPolicy } },
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
    //
    // Default: `{"kubernetes.io/os":"linux"}`
    withNodeSelector(nodeSelector): { webhook+: { nodeSelector: nodeSelector } },
    // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
    //
    // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
    //
    // Default: `{"kubernetes.io/os":"linux"}`
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { webhook+: { nodeSelector+: nodeSelector } },
    // Optional additional annotations to add to the webhook Pods.
    withPodAnnotations(podAnnotations): { webhook+: { podAnnotations: podAnnotations } },
    // Optional additional annotations to add to the webhook Pods.
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { webhook+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { webhook+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { webhook+: { podDisruptionBudget+: podDisruptionBudget } },
    // Optional additional labels to add to the Webhook Pods.
    //
    // Default: `{}`
    withPodLabels(podLabels): { webhook+: { podLabels: podLabels } },
    // Optional additional labels to add to the Webhook Pods.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { webhook+: { podLabels+: podLabels } },
    // Readiness probe values.
    // For more information, see [Container probes](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#container-probes).
    //
    // Default: `{"failureThreshold":3,"initialDelaySeconds":5,"periodSeconds":5,"successThreshold":1,"timeoutSeconds":1}`
    withReadinessProbe(readinessProbe): { webhook+: { readinessProbe: readinessProbe } },
    // Readiness probe values.
    // For more information, see [Container probes](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#container-probes).
    //
    // Default: `{"failureThreshold":3,"initialDelaySeconds":5,"periodSeconds":5,"successThreshold":1,"timeoutSeconds":1}`
    //
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { webhook+: { readinessProbe+: readinessProbe } },
    // Number of replicas of the cert-manager webhook to run.
    //
    // The default is 1, but in production set this to 2 or 3 to provide high availability.
    //
    // If `replicas > 1`, consider setting `webhook.podDisruptionBudget.enabled=true`.
    //
    // Default: `1`
    withReplicaCount(replicaCount): { webhook+: { replicaCount: replicaCount } },
    // Resources to provide to the cert-manager webhook pod.
    //
    // For example:
    // requests:
    //   cpu: 10m
    //   memory: 32Mi
    // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
    //
    // Default: `{}`
    withResources(resources): { webhook+: { resources: resources } },
    // Resources to provide to the cert-manager webhook pod.
    //
    // For example:
    // requests:
    //   cpu: 10m
    //   memory: 32Mi
    // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { webhook+: { resources+: resources } },
    // A Kubernetes Runtime Class to apply to ACME HTTP01 solver pods, if required. For more information, see [Runtime Class](https://kubernetes.io/docs/concepts/containers/).
    //
    // For example:
    // runtimeClassName: gvisor
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { webhook+: { runtimeClassName: runtimeClassName } },
    // The port that the webhook listens on for requests. In GKE private clusters, by default Kubernetes apiservers are allowed to talk to the cluster nodes only on 443 and 10250. Configuring securePort: 10250, therefore will work out-of-the-box without needing to add firewall rules or requiring NET_BIND_SERVICE capabilities to bind port numbers <1000.
    //
    // Default: `10250`
    withSecurePort(securePort): { webhook+: { securePort: securePort } },
    // Pod Security Context to be set on the webhook component Pod. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
    withSecurityContext(securityContext): { webhook+: { securityContext: securityContext } },
    // Pod Security Context to be set on the webhook component Pod. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
    //
    // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { webhook+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { webhook+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { webhook+: { serviceAccount+: serviceAccount } },
    // Optional additional annotations to add to the webhook Service.
    withServiceAnnotations(serviceAnnotations): { webhook+: { serviceAnnotations: serviceAnnotations } },
    // Optional additional annotations to add to the webhook Service.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAnnotationsMixin(serviceAnnotations): { webhook+: { serviceAnnotations+: serviceAnnotations } },
    // Optionally set the IP families for the controller Service that should be supported, in the order in which they should be applied to ClusterIP. Can be IPv4 and/or IPv6.
    //
    // Default: `[]`
    withServiceIPFamilies(serviceIPFamilies): { webhook+: { serviceIPFamilies: if std.isArray(v=serviceIPFamilies) then serviceIPFamilies else [serviceIPFamilies] } },
    // Optionally set the IP families for the controller Service that should be supported, in the order in which they should be applied to ClusterIP. Can be IPv4 and/or IPv6.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withServiceIPFamiliesMixin(serviceIPFamilies): { webhook+: { serviceIPFamilies+: if std.isArray(v=serviceIPFamilies) then serviceIPFamilies else [serviceIPFamilies] } },
    // Optionally set the IP family policy for the controller Service to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
    //
    // Default: `""`
    withServiceIPFamilyPolicy(serviceIPFamilyPolicy): { webhook+: { serviceIPFamilyPolicy: serviceIPFamilyPolicy } },
    // Optional additional labels to add to the Webhook Service.
    //
    // Default: `{}`
    withServiceLabels(serviceLabels): { webhook+: { serviceLabels: serviceLabels } },
    // Optional additional labels to add to the Webhook Service.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withServiceLabelsMixin(serviceLabels): { webhook+: { serviceLabels+: serviceLabels } },
    // Specifies how the service should be handled. Useful if you want to expose the webhook outside of the cluster. In some cases, the control plane cannot reach internal services.
    //
    // Default: `"ClusterIP"`
    withServiceType(serviceType): { webhook+: { serviceType: serviceType } },
    // The update strategy for the cert-manager webhook deployment. For more information, see the [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
    //
    // For example:
    // strategy:
    //   type: RollingUpdate
    //   rollingUpdate:
    //     maxSurge: 0
    //     maxUnavailable: 1
    //
    // Default: `{}`
    withStrategy(strategy): { webhook+: { strategy: strategy } },
    // The update strategy for the cert-manager webhook deployment. For more information, see the [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
    //
    // For example:
    // strategy:
    //   type: RollingUpdate
    //   rollingUpdate:
    //     maxSurge: 0
    //     maxUnavailable: 1
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { webhook+: { strategy+: strategy } },
    // The number of seconds the API server should wait for the webhook to respond before treating the call as a failure. The value must be between 1 and 30 seconds. For more information, see
    // [Validating webhook configuration v1](https://kubernetes.io/docs/reference/kubernetes-api/extend-resources/validating-webhook-configuration-v1/).
    //
    // The default is set to the maximum value of 30 seconds as users sometimes report that the connection between the K8S API server and the cert-manager webhook server times out. If *this* timeout is reached, the error message will be "context deadline exceeded", which doesn't help the user diagnose what phase of the HTTPS connection timed out. For example, it could be during DNS resolution, TCP connection, TLS negotiation, HTTP negotiation, or slow HTTP response from the webhook server. By setting this timeout to its maximum value the underlying timeout error message has more chance of being returned to the end user.
    //
    // Default: `30`
    withTimeoutSeconds(timeoutSeconds): { webhook+: { timeoutSeconds: timeoutSeconds } },
    // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
    //
    // For example:
    // tolerations:
    // - key: foo.bar.com/role
    //   operator: Equal
    //   value: master
    //   effect: NoSchedule
    //
    // Default: `[]`
    withTolerations(tolerations): { webhook+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
    //
    // For example:
    // tolerations:
    // - key: foo.bar.com/role
    //   operator: Equal
    //   value: master
    //   effect: NoSchedule
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { webhook+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // A list of Kubernetes TopologySpreadConstraints, if required. For more information, see [Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
    //
    // For example:
    // topologySpreadConstraints:
    // - maxSkew: 2
    //   topologyKey: topology.kubernetes.io/zone
    //   whenUnsatisfiable: ScheduleAnyway
    //   labelSelector:
    //     matchLabels:
    //       app.kubernetes.io/instance: cert-manager
    //       app.kubernetes.io/component: controller
    //
    // Default: `[]`
    withTopologySpreadConstraints(topologySpreadConstraints): { webhook+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // A list of Kubernetes TopologySpreadConstraints, if required. For more information, see [Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
    //
    // For example:
    // topologySpreadConstraints:
    // - maxSkew: 2
    //   topologyKey: topology.kubernetes.io/zone
    //   whenUnsatisfiable: ScheduleAnyway
    //   labelSelector:
    //     matchLabels:
    //       app.kubernetes.io/instance: cert-manager
    //       app.kubernetes.io/component: controller
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { webhook+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Overrides the mutating webhook and validating webhook so they reach the webhook service using the `url` field instead of a service.
    //
    // Default: `{}`
    withUrl(url): { webhook+: { url: url } },
    // Overrides the mutating webhook and validating webhook so they reach the webhook service using the `url` field instead of a service.
    //
    // Default: `{}`
    //
    // **Note:** This function merges passed data with existing values
    withUrlMixin(url): { webhook+: { url+: url } },
    withValidatingWebhookConfiguration(validatingWebhookConfiguration): { webhook+: { validatingWebhookConfiguration: validatingWebhookConfiguration } },
    // Optional additional annotations to add to the webhook ValidatingWebhookConfiguration.
    withValidatingWebhookConfigurationAnnotations(validatingWebhookConfigurationAnnotations): { webhook+: { validatingWebhookConfigurationAnnotations: validatingWebhookConfigurationAnnotations } },
    // Optional additional annotations to add to the webhook ValidatingWebhookConfiguration.
    //
    // **Note:** This function merges passed data with existing values
    withValidatingWebhookConfigurationAnnotationsMixin(validatingWebhookConfigurationAnnotations): { webhook+: { validatingWebhookConfigurationAnnotations+: validatingWebhookConfigurationAnnotations } },
    // **Note:** This function merges passed data with existing values
    withValidatingWebhookConfigurationMixin(validatingWebhookConfiguration): { webhook+: { validatingWebhookConfiguration+: validatingWebhookConfiguration } },
    // Additional volume mounts to add to the cert-manager controller container.
    //
    // Default: `[]`
    withVolumeMounts(volumeMounts): { webhook+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volume mounts to add to the cert-manager controller container.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { webhook+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to add to the cert-manager controller pod.
    //
    // Default: `[]`
    withVolumes(volumes): { webhook+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to add to the cert-manager controller pod.
    //
    // Default: `[]`
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { webhook+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  withAcmesolver(acmesolver): { acmesolver: acmesolver },
  // **Note:** This function merges passed data with existing values
  withAcmesolverMixin(acmesolver): { acmesolver+: acmesolver },
  // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
  //
  // For example:
  // affinity:
  //   nodeAffinity:
  //    requiredDuringSchedulingIgnoredDuringExecution:
  //      nodeSelectorTerms:
  //      - matchExpressions:
  //        - key: foo.bar.com/role
  //          operator: In
  //          values:
  //          - master
  //
  // Default: `{}`
  withAffinity(affinity): { affinity: affinity },
  // A Kubernetes Affinity, if required. For more information, see [Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity).
  //
  // For example:
  // affinity:
  //   nodeAffinity:
  //    requiredDuringSchedulingIgnoredDuringExecution:
  //      nodeSelectorTerms:
  //      - matchExpressions:
  //        - key: foo.bar.com/role
  //          operator: In
  //          values:
  //          - master
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // List of signer names that cert-manager will approve by default. CertificateRequests referencing these signer names will be auto-approved by cert-manager. Defaults to just approving the cert-manager.io Issuer and ClusterIssuer issuers. When set to an empty array, ALL issuers will be auto-approved by cert-manager. To disable the auto-approval, because, e.g., you are using approver-policy, you can enable 'disableAutoApproval'.
  // ref: https://cert-manager.io/docs/concepts/certificaterequest/#approval
  //
  // Default: `["issuers.cert-manager.io/*","clusterissuers.cert-manager.io/*"]`
  withApproveSignerNames(approveSignerNames): { approveSignerNames: if std.isArray(v=approveSignerNames) then approveSignerNames else [approveSignerNames] },
  // List of signer names that cert-manager will approve by default. CertificateRequests referencing these signer names will be auto-approved by cert-manager. Defaults to just approving the cert-manager.io Issuer and ClusterIssuer issuers. When set to an empty array, ALL issuers will be auto-approved by cert-manager. To disable the auto-approval, because, e.g., you are using approver-policy, you can enable 'disableAutoApproval'.
  // ref: https://cert-manager.io/docs/concepts/certificaterequest/#approval
  //
  // Default: `["issuers.cert-manager.io/*","clusterissuers.cert-manager.io/*"]`
  //
  // **Note:** This function appends passed data to existing values
  withApproveSignerNamesMixin(approveSignerNames): { approveSignerNames+: if std.isArray(v=approveSignerNames) then approveSignerNames else [approveSignerNames] },
  // Automounting API credentials for a particular pod.
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withCainjector(cainjector): { cainjector: cainjector },
  // **Note:** This function merges passed data with existing values
  withCainjectorMixin(cainjector): { cainjector+: cainjector },
  // Override the namespace used to store DNS provider credentials etc. for ClusterIssuer resources. By default, the same namespace as cert-manager is deployed within is used. This namespace will not be automatically created by the Helm chart.
  //
  // Default: `""`
  withClusterResourceNamespace(clusterResourceNamespace): { clusterResourceNamespace: clusterResourceNamespace },
  // This property is used to configure options for the controller pod. This allows setting options that would usually be provided using flags.
  //
  // If `apiVersion` and `kind` are unspecified they default to the current latest version (currently `controller.config.cert-manager.io/v1alpha1`). You can pin the version by specifying the `apiVersion` yourself.
  //
  // For example:
  // config:
  //   apiVersion: controller.config.cert-manager.io/v1alpha1
  //   kind: ControllerConfiguration
  //   logging:
  //     verbosity: 2
  //     format: text
  //   leaderElectionConfig:
  //     namespace: kube-system
  //   kubernetesAPIQPS: 9000
  //   kubernetesAPIBurst: 9000
  //   numberOfConcurrentWorkers: 200
  //   gatewayAPI:
  //     enabled: true
  //   # Feature gates as of v1.21.0. Listed with their default values.
  //   # See https://cert-manager.io/docs/cli/controller/
  //   featureGates:
  //     AllAlpha: false # ALPHA - default=false
  //     AllBeta: false # BETA - default=false
  //     ACMEHTTP01IngressPathTypeExact: true # BETA - default=true
  //     ACMEUseARI: false # ALPHA - default=false
  //     ExperimentalCertificateSigningRequestControllers: false # ALPHA - default=false
  //     ExperimentalGatewayAPISupport: true # BETA - default=true
  //     ListenerSets: false # ALPHA - default=false
  //     LiteralCertificateSubject: true # BETA - default=true
  //     NameConstraints: true # BETA - default=true
  //     OtherNames: true # BETA - default=true
  //     SecretsFilteredCaching: true # BETA - default=true
  //     ServerSideApply: false # ALPHA - default=false
  //     StableCertificateRequestName: true # BETA - default=true
  //     UseCertificateRequestBasicConstraints: false # ALPHA - default=false
  //   # Configure the metrics server for TLS
  //   # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
  //   metricsTLSConfig:
  //     dynamic:
  //       secretNamespace: "cert-manager"
  //       secretName: "cert-manager-metrics-ca"
  //       dnsNames:
  //       - cert-manager-metrics
  //   # Configure PEM size limits for certificate validation
  //   # Useful for certificates with many DNS names (e.g., Istio gateways with 100+ DNS names)
  //   pemSizeLimitsConfig:
  //     maxCertificateSize: 36500     # Maximum size in bytes for individual certificates (default: 36500)
  //     maxPrivateKeySize: 13000      # Maximum size in bytes for private keys (default: 13000)
  //     maxChainLength: 95000         # Maximum size in bytes for certificate chains (default: 95000)
  //     maxBundleSize: 330000         # Maximum size in bytes for certificate bundles (default: 330000)
  //   # Configure certificate request backoff durations
  //   certificateRequestMinimumBackoffDuration: 1h
  //   certificateRequestMaximumBackoffDuration: 32h
  //
  // Default: `{}`
  withConfig(config): { config: config },
  // This property is used to configure options for the controller pod. This allows setting options that would usually be provided using flags.
  //
  // If `apiVersion` and `kind` are unspecified they default to the current latest version (currently `controller.config.cert-manager.io/v1alpha1`). You can pin the version by specifying the `apiVersion` yourself.
  //
  // For example:
  // config:
  //   apiVersion: controller.config.cert-manager.io/v1alpha1
  //   kind: ControllerConfiguration
  //   logging:
  //     verbosity: 2
  //     format: text
  //   leaderElectionConfig:
  //     namespace: kube-system
  //   kubernetesAPIQPS: 9000
  //   kubernetesAPIBurst: 9000
  //   numberOfConcurrentWorkers: 200
  //   gatewayAPI:
  //     enabled: true
  //   # Feature gates as of v1.21.0. Listed with their default values.
  //   # See https://cert-manager.io/docs/cli/controller/
  //   featureGates:
  //     AllAlpha: false # ALPHA - default=false
  //     AllBeta: false # BETA - default=false
  //     ACMEHTTP01IngressPathTypeExact: true # BETA - default=true
  //     ACMEUseARI: false # ALPHA - default=false
  //     ExperimentalCertificateSigningRequestControllers: false # ALPHA - default=false
  //     ExperimentalGatewayAPISupport: true # BETA - default=true
  //     ListenerSets: false # ALPHA - default=false
  //     LiteralCertificateSubject: true # BETA - default=true
  //     NameConstraints: true # BETA - default=true
  //     OtherNames: true # BETA - default=true
  //     SecretsFilteredCaching: true # BETA - default=true
  //     ServerSideApply: false # ALPHA - default=false
  //     StableCertificateRequestName: true # BETA - default=true
  //     UseCertificateRequestBasicConstraints: false # ALPHA - default=false
  //   # Configure the metrics server for TLS
  //   # See https://cert-manager.io/docs/devops-tips/prometheus-metrics/#tls
  //   metricsTLSConfig:
  //     dynamic:
  //       secretNamespace: "cert-manager"
  //       secretName: "cert-manager-metrics-ca"
  //       dnsNames:
  //       - cert-manager-metrics
  //   # Configure PEM size limits for certificate validation
  //   # Useful for certificates with many DNS names (e.g., Istio gateways with 100+ DNS names)
  //   pemSizeLimitsConfig:
  //     maxCertificateSize: 36500     # Maximum size in bytes for individual certificates (default: 36500)
  //     maxPrivateKeySize: 13000      # Maximum size in bytes for private keys (default: 13000)
  //     maxChainLength: 95000         # Maximum size in bytes for certificate chains (default: 95000)
  //     maxBundleSize: 330000         # Maximum size in bytes for certificate bundles (default: 330000)
  //   # Configure certificate request backoff durations
  //   certificateRequestMinimumBackoffDuration: 1h
  //   certificateRequestMaximumBackoffDuration: 32h
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withConfigMixin(config): { config+: config },
  // Container Security Context to be set on the controller component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
  //
  // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // Container Security Context to be set on the controller component container. For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
  //
  // Default: `{"allowPrivilegeEscalation":false,"capabilities":{"drop":["ALL"]},"readOnlyRootFilesystem":true}`
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withCrds(crds): { crds: crds },
  // **Note:** This function merges passed data with existing values
  withCrdsMixin(crds): { crds+: crds },
  // Field used by our release pipeline to produce the static manifests. The field defaults to "helm" but is set to "static" when we render the static YAML manifests.
  //
  // Default: `"helm"`
  withCreator(creator): { creator: creator },
  // Optional additional annotations to add to the controller Deployment.
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // Optional additional annotations to add to the controller Deployment.
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  // Option to disable cert-manager's build-in auto-approver. The auto-approver approves all CertificateRequests that reference issuers matching the 'approveSignerNames' option. This 'disableAutoApproval' option is useful when you want to make all approval decisions using a different approver (like approver-policy - https://github.com/cert-manager/approver-policy).
  //
  // Default: `false`
  withDisableAutoApproval(disableAutoApproval): { disableAutoApproval: disableAutoApproval },
  // A comma-separated string with the host and port of the recursive nameservers cert-manager should query.
  //
  // Default: `""`
  withDns01RecursiveNameservers(dns01RecursiveNameservers): { dns01RecursiveNameservers: dns01RecursiveNameservers },
  // Forces cert-manager to use only the recursive nameservers for verification. Enabling this option could cause the DNS01 self check to take longer owing to caching performed by the recursive nameservers.
  //
  // Default: `false`
  withDns01RecursiveNameserversOnly(dns01RecursiveNameserversOnly): { dns01RecursiveNameserversOnly: dns01RecursiveNameserversOnly },
  // When this flag is enabled, secrets will be automatically removed when the certificate resource is deleted.
  //
  // Default: `false`
  withEnableCertificateOwnerRef(enableCertificateOwnerRef): { enableCertificateOwnerRef: enableCertificateOwnerRef },
  // enableServiceLinks indicates whether information about services should be injected into the pod's environment variables, matching the syntax of Docker links.
  //
  // Default: `false`
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  // Field that can be used as a condition when cert-manager is a dependency. This definition is only here as a placeholder such that it is included in the json schema. See https://helm.sh/docs/chart_best_practices/dependencies/#conditions-and-tags for more info.
  //
  // Default: `true`
  withEnabled(enabled): { enabled: enabled },
  withExternalIssuers(externalIssuers): { externalIssuers: externalIssuers },
  // **Note:** This function merges passed data with existing values
  withExternalIssuersMixin(externalIssuers): { externalIssuers+: externalIssuers },
  // Additional command line flags to pass to cert-manager controller binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-controller:<version> --help`.
  //
  // Use this flag to enable or disable arbitrary controllers. For example, to disable the CertificateRequests approver.
  //
  // For example:
  // extraArgs:
  //   - --controllers=*,-certificaterequests-approver
  //
  // Default: `[]`
  withExtraArgs(extraArgs): { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // Additional command line flags to pass to cert-manager controller binary. To see all available flags run `docker run quay.io/jetstack/cert-manager-controller:<version> --help`.
  //
  // Use this flag to enable or disable arbitrary controllers. For example, to disable the CertificateRequests approver.
  //
  // For example:
  // extraArgs:
  //   - --controllers=*,-certificaterequests-approver
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withExtraArgsMixin(extraArgs): { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] },
  // Extra containers to add to the pod spec in the deployment of the cert-manager controller. For example, to deploy the [aws_signing_helper](https://github.com/aws/rolesanywhere-credential-helper) (replacing the ARNs as relevant):
  // extraEnv:
  //   - name: AWS_EC2_METADATA_SERVICE_ENDPOINT
  //     value: http://127.0.0.1:9911
  // extraContainers:
  //   - name: rolesanywhere-credential-helper
  //     image: public.ecr.aws/rolesanywhere/credential-helper:latest
  //     command: [aws_signing_helper]
  //     args:
  //       - serve
  //       - --private-key
  //       - /etc/cert/tls.key
  //       - --certificate
  //       - /etc/cert/tls.crt
  //       - --role-arn
  //       - $ROLE_ARN
  //       - --profile-arn
  //       - $PROFILE_ARN
  //       - --trust-anchor-arn
  //       - $TRUST_ANCHOR_ARN
  //     volumeMounts:
  //       - name: cert
  //         mountPath: /etc/cert/
  //         readOnly: true
  // volumes:
  //   - name: cert
  //     secret:
  //       secretName: cert
  //
  // Default: `[]`
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Extra containers to add to the pod spec in the deployment of the cert-manager controller. For example, to deploy the [aws_signing_helper](https://github.com/aws/rolesanywhere-credential-helper) (replacing the ARNs as relevant):
  // extraEnv:
  //   - name: AWS_EC2_METADATA_SERVICE_ENDPOINT
  //     value: http://127.0.0.1:9911
  // extraContainers:
  //   - name: rolesanywhere-credential-helper
  //     image: public.ecr.aws/rolesanywhere/credential-helper:latest
  //     command: [aws_signing_helper]
  //     args:
  //       - serve
  //       - --private-key
  //       - /etc/cert/tls.key
  //       - --certificate
  //       - /etc/cert/tls.crt
  //       - --role-arn
  //       - $ROLE_ARN
  //       - --profile-arn
  //       - $PROFILE_ARN
  //       - --trust-anchor-arn
  //       - $TRUST_ANCHOR_ARN
  //     volumeMounts:
  //       - name: cert
  //         mountPath: /etc/cert/
  //         readOnly: true
  // volumes:
  //   - name: cert
  //     secret:
  //       secretName: cert
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Additional environment variables to pass to cert-manager controller binary.
  // For example:
  // extraEnv:
  // - name: SOME_VAR
  //   value: 'some value'
  //
  // Default: `[]`
  withExtraEnv(extraEnv): { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  // Additional environment variables to pass to cert-manager controller binary.
  // For example:
  // extraEnv:
  // - name: SOME_VAR
  //   value: 'some value'
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvMixin(extraEnv): { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] },
  // Create dynamic manifests via values.
  //
  // For example:
  // extraObjects:
  //   - |
  //     apiVersion: v1
  //     kind: ConfigMap
  //     metadata:
  //       name: '{{ template "cert-manager.fullname" . }}-extra-configmap'
  //
  // Default: `[]`
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Create dynamic manifests via values.
  //
  // For example:
  // extraObjects:
  //   - |
  //     apiVersion: v1
  //     kind: ConfigMap
  //     metadata:
  //       name: '{{ template "cert-manager.fullname" . }}-extra-configmap'
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // A comma-separated list of feature gates that should be enabled on the controller pod.
  //
  // Default: `""`
  withFeatureGates(featureGates): { featureGates: featureGates },
  // Override the "cert-manager.fullname" value. This value is used as part of most of the names of the resources created by this Helm chart.
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Global values shared across all (sub)charts
  withGlobal(global): { global: global },
  // Global values shared across all (sub)charts
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Optional hostAliases for cert-manager-controller pods. May be useful when performing ACME DNS-01 self checks.
  //
  // Default: `[]`
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Optional hostAliases for cert-manager-controller pods. May be useful when performing ACME DNS-01 self checks.
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Configures the HTTP_PROXY environment variable where a HTTP proxy is required.
  withHttpProxy(httpProxy): { http_proxy: httpProxy },
  // Configures the HTTPS_PROXY environment variable where a HTTP proxy is required.
  withHttpsProxy(httpsProxy): { https_proxy: httpsProxy },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // The repository namespace used for all cert-manager images by default.
  // Examples:
  // - jetstack
  // - cert-manager
  //
  // Default: `"jetstack"`
  withImageNamespace(imageNamespace): { imageNamespace: imageNamespace },
  // The container registry used for all cert-manager images by default. This can include path prefixes (e.g. `artifactory.example.com/docker`).
  //
  // Default: `"quay.io"`
  withImageRegistry(imageRegistry): { imageRegistry: imageRegistry },
  withIngressShim(ingressShim): { ingressShim: ingressShim },
  // **Note:** This function merges passed data with existing values
  withIngressShimMixin(ingressShim): { ingressShim+: ingressShim },
  // This option is equivalent to setting crds.enabled=true and crds.keep=true. Deprecated: use crds.enabled and crds.keep instead.
  //
  // Default: `false`
  withInstallCRDs(installCRDs): { installCRDs: installCRDs },
  // LivenessProbe settings for the controller container of the controller Pod.
  //
  // This is enabled by default, in order to enable the clock-skew liveness probe that restarts the controller in case of a skew between the system clock and the monotonic clock. LivenessProbe durations and thresholds are based on those used for the Kubernetes controller-manager. For more information see the following on the
  // [Kubernetes GitHub repository](https://github.com/kubernetes/kubernetes/blob/806b30170c61a38fedd54cc9ede4cd6275a1ad3b/cmd/kubeadm/app/util/staticpod/utils.go#L241-L245).
  //
  // Default: `{"enabled":true,"failureThreshold":8,"initialDelaySeconds":10,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1...`
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // LivenessProbe settings for the controller container of the controller Pod.
  //
  // This is enabled by default, in order to enable the clock-skew liveness probe that restarts the controller in case of a skew between the system clock and the monotonic clock. LivenessProbe durations and thresholds are based on those used for the Kubernetes controller-manager. For more information see the following on the
  // [Kubernetes GitHub repository](https://github.com/kubernetes/kubernetes/blob/806b30170c61a38fedd54cc9ede4cd6275a1ad3b/cmd/kubeadm/app/util/staticpod/utils.go#L241-L245).
  //
  // Default: `{"enabled":true,"failureThreshold":8,"initialDelaySeconds":10,"periodSeconds":10,"successThreshold":1,"timeoutSeconds":1...`
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // The maximum number of challenges that can be scheduled as 'processing' at once.
  //
  // Default: `60`
  withMaxConcurrentChallenges(maxConcurrentChallenges): { maxConcurrentChallenges: maxConcurrentChallenges },
  // Override the "cert-manager.name" value, which is used to annotate some of the resources that are created by this Chart (using "app.kubernetes.io/name"). NOTE: There are some inconsistencies in the Helm chart when it comes to these annotations (some resources use, e.g., "cainjector.name" which resolves to the value "cainjector").
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // This namespace allows you to define where the services are installed into. If not set then they use the namespace of the release. This is helpful when installing cert manager as a chart dependency (sub chart).
  //
  // Default: `""`
  withNamespace(namespace): { namespace: namespace },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  // Configures the NO_PROXY environment variable where a HTTP proxy is required, but certain domains should be excluded.
  withNoProxy(noProxy): { no_proxy: noProxy },
  // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
  //
  // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
  //
  // Default: `{"kubernetes.io/os":"linux"}`
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // The nodeSelector on Pods tells Kubernetes to schedule Pods on the nodes with matching labels. For more information, see [Assigning Pods to Nodes](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/).
  //
  // This default ensures that Pods are only scheduled to Linux nodes. It prevents Pods being scheduled to Windows nodes in a mixed OS cluster.
  //
  // Default: `{"kubernetes.io/os":"linux"}`
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Optional additional annotations to add to the controller Pods.
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Optional additional annotations to add to the controller Pods.
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Pod DNS configuration. The podDnsConfig field is optional and can work with any podDnsPolicy settings. However, when a Pod's dnsPolicy is set to "None", the dnsConfig field has to be specified. For more information, see [Pod's DNS Config](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config).
  withPodDnsConfig(podDnsConfig): { podDnsConfig: podDnsConfig },
  // Pod DNS configuration. The podDnsConfig field is optional and can work with any podDnsPolicy settings. However, when a Pod's dnsPolicy is set to "None", the dnsConfig field has to be specified. For more information, see [Pod's DNS Config](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-dns-config).
  //
  // **Note:** This function merges passed data with existing values
  withPodDnsConfigMixin(podDnsConfig): { podDnsConfig+: podDnsConfig },
  // Pod DNS policy.
  // For more information, see [Pod's DNS Policy](https://kubernetes.io/docs/concepts/services-networking/dns-pod-service/#pod-s-dns-policy).
  withPodDnsPolicy(podDnsPolicy): { podDnsPolicy: podDnsPolicy },
  // Optional additional labels to add to the controller Pods.
  //
  // Default: `{}`
  withPodLabels(podLabels): { podLabels: podLabels },
  // Optional additional labels to add to the controller Pods.
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  // The number of replicas of the cert-manager controller to run.
  //
  // The default is 1, but in production set this to 2 or 3 to provide high availability.
  //
  // If `replicas > 1`, consider setting `podDisruptionBudget.enabled=true`.
  //
  // Note that cert-manager uses leader election to ensure that there can only be a single instance active at a time.
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Resources to provide to the cert-manager controller pod.
  //
  // For example:
  // requests:
  //   cpu: 10m
  //   memory: 32Mi
  // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
  //
  // Default: `{}`
  withResources(resources): { resources: resources },
  // Resources to provide to the cert-manager controller pod.
  //
  // For example:
  // requests:
  //   cpu: 10m
  //   memory: 32Mi
  // For more information, see [Resource Management for Pods and Containers](https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/).
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // A Kubernetes Runtime Class to apply to ACME HTTP01 solver pods, if required. For more information, see [Runtime Class](https://kubernetes.io/docs/concepts/containers/).
  //
  // For example:
  // runtimeClassName: gvisor
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Pod Security Context.
  // For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
  //
  // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
  withSecurityContext(securityContext): { securityContext: securityContext },
  // Pod Security Context.
  // For more information, see [Configure a Security Context for a Pod or Container](https://kubernetes.io/docs/tasks/configure-pod-container/security-context/).
  //
  // Default: `{"runAsNonRoot":true,"seccompProfile":{"type":"RuntimeDefault"}}`
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // Optional annotations to add to the controller Service.
  withServiceAnnotations(serviceAnnotations): { serviceAnnotations: serviceAnnotations },
  // Optional annotations to add to the controller Service.
  //
  // **Note:** This function merges passed data with existing values
  withServiceAnnotationsMixin(serviceAnnotations): { serviceAnnotations+: serviceAnnotations },
  // Optionally set the IP families for the controller Service that should be supported, in the order in which they should be applied to ClusterIP. Can be IPv4 and/or IPv6.
  withServiceIPFamilies(serviceIPFamilies): { serviceIPFamilies: if std.isArray(v=serviceIPFamilies) then serviceIPFamilies else [serviceIPFamilies] },
  // Optionally set the IP families for the controller Service that should be supported, in the order in which they should be applied to ClusterIP. Can be IPv4 and/or IPv6.
  //
  // **Note:** This function appends passed data to existing values
  withServiceIPFamiliesMixin(serviceIPFamilies): { serviceIPFamilies+: if std.isArray(v=serviceIPFamilies) then serviceIPFamilies else [serviceIPFamilies] },
  // Optionally set the IP family policy for the controller Service to configure dual-stack; see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services).
  withServiceIPFamilyPolicy(serviceIPFamilyPolicy): { serviceIPFamilyPolicy: serviceIPFamilyPolicy },
  // Optional additional labels to add to the controller Service.
  withServiceLabels(serviceLabels): { serviceLabels: serviceLabels },
  // Optional additional labels to add to the controller Service.
  //
  // **Note:** This function merges passed data with existing values
  withServiceLabelsMixin(serviceLabels): { serviceLabels+: serviceLabels },
  withStartupapicheck(startupapicheck): { startupapicheck: startupapicheck },
  // **Note:** This function merges passed data with existing values
  withStartupapicheckMixin(startupapicheck): { startupapicheck+: startupapicheck },
  // Deployment update strategy for the cert-manager controller deployment. For more information, see the [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
  //
  // For example:
  // strategy:
  //   type: RollingUpdate
  //   rollingUpdate:
  //     maxSurge: 0
  //     maxUnavailable: 1
  //
  // Default: `{}`
  withStrategy(strategy): { strategy: strategy },
  // Deployment update strategy for the cert-manager controller deployment. For more information, see the [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy).
  //
  // For example:
  // strategy:
  //   type: RollingUpdate
  //   rollingUpdate:
  //     maxSurge: 0
  //     maxUnavailable: 1
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withStrategyMixin(strategy): { strategy+: strategy },
  // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
  //
  // For example:
  // tolerations:
  // - key: foo.bar.com/role
  //   operator: Equal
  //   value: master
  //   effect: NoSchedule
  //
  // Default: `[]`
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // A list of Kubernetes Tolerations, if required. For more information, see [Tolerations](https://kubernetes.io/docs/concepts/scheduling-eviction/taint-and-toleration/).
  //
  // For example:
  // tolerations:
  // - key: foo.bar.com/role
  //   operator: Equal
  //   value: master
  //   effect: NoSchedule
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // A list of Kubernetes TopologySpreadConstraints, if required. For more information, see [Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
  //
  // For example:
  // topologySpreadConstraints:
  // - maxSkew: 2
  //   topologyKey: topology.kubernetes.io/zone
  //   whenUnsatisfiable: ScheduleAnyway
  //   labelSelector:
  //     matchLabels:
  //       app.kubernetes.io/instance: cert-manager
  //       app.kubernetes.io/component: controller
  //
  // Default: `[]`
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // A list of Kubernetes TopologySpreadConstraints, if required. For more information, see [Topology Spread Constraints](https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/).
  //
  // For example:
  // topologySpreadConstraints:
  // - maxSkew: 2
  //   topologyKey: topology.kubernetes.io/zone
  //   whenUnsatisfiable: ScheduleAnyway
  //   labelSelector:
  //     matchLabels:
  //       app.kubernetes.io/instance: cert-manager
  //       app.kubernetes.io/component: controller
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Values passed through to the vault-issuer sub-chart when
  // `externalIssuers.vault` is true. For the available options, see
  // https://github.com/cert-manager/vault-issuer/blob/main/deploy/charts/vault-issuer/README.md
  //
  // `vault-issuer.app.issuer.clusterResourceNamespace` must equal the namespace
  // cert-manager reads ClusterIssuer Secrets from: `clusterResourceNamespace` if set, otherwise the release namespace. The sub-chart defaults it to
  // `cert-manager`, so set it explicitly when installing anywhere else. The chart
  // refuses to render if the two disagree.
  //
  // For example:
  // vault-issuer:
  //   app:
  //     logLevel: 2
  //     issuer:
  //       clusterResourceNamespace: my-cert-manager-namespace
  //
  // Default: `{}`
  withVaultIssuer(vaultIssuer): { 'vault-issuer': vaultIssuer },
  // Values passed through to the vault-issuer sub-chart when
  // `externalIssuers.vault` is true. For the available options, see
  // https://github.com/cert-manager/vault-issuer/blob/main/deploy/charts/vault-issuer/README.md
  //
  // `vault-issuer.app.issuer.clusterResourceNamespace` must equal the namespace
  // cert-manager reads ClusterIssuer Secrets from: `clusterResourceNamespace` if set, otherwise the release namespace. The sub-chart defaults it to
  // `cert-manager`, so set it explicitly when installing anywhere else. The chart
  // refuses to render if the two disagree.
  //
  // For example:
  // vault-issuer:
  //   app:
  //     logLevel: 2
  //     issuer:
  //       clusterResourceNamespace: my-cert-manager-namespace
  //
  // Default: `{}`
  //
  // **Note:** This function merges passed data with existing values
  withVaultIssuerMixin(vaultIssuer): { 'vault-issuer'+: vaultIssuer },
  // Additional volume mounts to add to the cert-manager controller container.
  //
  // Default: `[]`
  withVolumeMounts(volumeMounts): { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // Additional volume mounts to add to the cert-manager controller container.
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withVolumeMountsMixin(volumeMounts): { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] },
  // Additional volumes to add to the cert-manager controller pod.
  //
  // Default: `[]`
  withVolumes(volumes): { volumes: if std.isArray(v=volumes) then volumes else [volumes] },
  // Additional volumes to add to the cert-manager controller pod.
  //
  // Default: `[]`
  //
  // **Note:** This function appends passed data to existing values
  withVolumesMixin(volumes): { volumes+: if std.isArray(v=volumes) then volumes else [volumes] },
  withWebhook(webhook): { webhook: webhook },
  // **Note:** This function merges passed data with existing values
  withWebhookMixin(webhook): { webhook+: webhook },
}
