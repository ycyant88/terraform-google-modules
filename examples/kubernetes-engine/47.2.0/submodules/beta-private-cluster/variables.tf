variable "add_cluster_firewall_rules" {
  description = "Create additional firewall rules"
  type        = bool
  default     = false
}

variable "add_master_webhook_firewall_rules" {
  description = "Create master_webhook firewall rules for ports defined in firewall_inbound_ports"
  type        = bool
  default     = false
}

variable "add_shadow_firewall_rules" {
  description = "Create GKE shadow firewall (the same as default firewall rules with firewall logs enabled)."
  type        = bool
  default     = false
}

variable "additional_ip_range_pods" {
  description = "List of _names_ of the additional secondary subnet ip ranges to use for pods"
  type        = list(string)
  default     = []
}

variable "additional_ip_ranges_config" {
  description = "the configuration for individual additional subnetworks attached to the cluster"
  type        = list(object({ subnetwork = string, pod_ipv4_range_names = list(string) }))
  default     = []
}

variable "additive_vpc_scope_dns_domain" {
  description = "This will enable Cloud DNS additive VPC scope. Must provide a domain name that is unique within the VPC. For this to work cluster_dns = CLOUD_DNS and cluster_dns_scope = CLUSTER_SCOPE must both be set as well."
  type        = string
  default     = ""
}

variable "agent_sandbox_enabled" {
  description = "The status of the Agent Sandbox addon, which isolates untrusted code execution (requires GKE version 1.35.2-gke.1269000 or later and a gVisor-enabled node pool)"
  type        = bool
  default     = null
}

variable "anonymous_authentication_config_mode" {
  description = "Allows users to restrict or enable anonymous access to the cluster. Valid values are ENABLED and LIMITED."
  type        = string
  default     = null
}

variable "authenticator_security_group" {
  description = "The name of the RBAC security group for use with Google security groups in Kubernetes RBAC. Group name must be in format gke-security-groups@yourdomain.com"
  type        = string
  default     = null
}

variable "boot_disk_kms_key" {
  description = "The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool, if not overridden in node_pools. This should be of the form projects/[KEY_PROJECT_ID]/locations/[LOCATION]/keyRings/[RING_NAME]/cryptoKeys/[KEY_NAME]. For more information about protecting resources with Cloud KMS Keys please see: https://cloud.google.com/compute/docs/disks/customer-managed-encryption"
  type        = string
  default     = null
}

variable "cloudrun" {
  description = "(Beta) Enable CloudRun addon"
  type        = bool
  default     = false
}

variable "cloudrun_load_balancer_type" {
  description = "(Beta) Configure the Cloud Run load balancer type. External by default. Set to LOAD_BALANCER_TYPE_INTERNAL to configure as an internal load balancer."
  type        = string
  default     = ""
}

variable "cluster_autoscaling" {
  description = "Cluster autoscaling configuration. See [more details](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1beta1/projects.locations.clusters#clusterautoscaling)"
  type = object({
    enabled                      = bool
    autoscaling_profile          = string
    min_cpu_cores                = optional(number)
    max_cpu_cores                = optional(number)
    min_memory_gb                = optional(number)
    max_memory_gb                = optional(number)
    gpu_resources                = list(object({ resource_type = string, minimum = number, maximum = number }))
    auto_repair                  = bool
    auto_upgrade                 = bool
    disk_size                    = optional(number)
    disk_type                    = optional(string)
    image_type                   = optional(string)
    strategy                     = optional(string)
    max_surge                    = optional(number)
    max_unavailable              = optional(number)
    node_pool_soak_duration      = optional(string)
    batch_soak_duration          = optional(string)
    batch_percentage             = optional(number)
    batch_node_count             = optional(number)
    enable_secure_boot           = optional(bool, false)
    enable_integrity_monitoring  = optional(bool, true)
    enable_default_compute_class = optional(bool, false)
  })
  default = { "auto_repair" : true, "auto_upgrade" : true, "autoscaling_profile" : "BALANCED", "disk_size" : 100, "disk_type" : "pd-standard", "enable_default_compute_class" : false, "enable_integrity_monitoring" : true, "enable_secure_boot" : false, "enabled" : false, "gpu_resources" : [], "image_type" : "COS_CONTAINERD", "max_cpu_cores" : 0, "max_memory_gb" : 0, "min_cpu_cores" : 0, "min_memory_gb" : 0 }
}

variable "cluster_dns_domain" {
  description = "The suffix used for all cluster service records."
  type        = string
  default     = ""
}

variable "cluster_dns_provider" {
  description = "Which in-cluster DNS provider should be used. PROVIDER_UNSPECIFIED (default) or PLATFORM_DEFAULT or CLOUD_DNS."
  type        = string
  default     = "PROVIDER_UNSPECIFIED"
}

variable "cluster_dns_scope" {
  description = "The scope of access to cluster DNS records. DNS_SCOPE_UNSPECIFIED (default) or CLUSTER_SCOPE or VPC_SCOPE. "
  type        = string
  default     = "DNS_SCOPE_UNSPECIFIED"
}

variable "cluster_ipv4_cidr" {
  description = "The IP address range of the kubernetes pods in this cluster. Default is an automatically assigned CIDR."
  type        = string
  default     = null
}

variable "cluster_resource_labels" {
  description = "The GCE resource labels (a map of key/value pairs) to be applied to the cluster"
  type        = map(string)
  default     = {}
}

variable "cluster_telemetry_type" {
  description = "Available options include ENABLED, DISABLED, and SYSTEM_ONLY"
  type        = string
  default     = null
}

variable "confidential_instance_type" {
  description = "The confidential computing technology for nodes (SEV, SEV_SNP, or TDX). Setting this enables Confidential GKE Nodes at the cluster level, even if enable_confidential_nodes = false is set explicitly. If omitted while enable_confidential_nodes is true, GKE defaults to SEV. Adding or changing this value forces cluster recreation. Unsetting it later leaves the Optional + Computed confidential_nodes block in state with no diff, unless enable_confidential_nodes = true remains set while removing SEV_SNP or TDX, which forces recreation."
  type        = string
  default     = null
}

variable "config_connector" {
  description = "Whether ConfigConnector is enabled for this cluster."
  type        = bool
  default     = false
}

variable "configure_ip_masq" {
  description = "Enables the installation of ip masquerading, which is usually no longer required when using aliasied IP addresses. IP masquerading uses a kubectl call, so when you have a private cluster, you will need access to the API server."
  type        = bool
  default     = false
}

variable "create_service_account" {
  description = "Defines if service account specified to run nodes should be created."
  type        = bool
  default     = true
}

variable "database_encryption" {
  description = "Application-layer Secrets Encryption settings. The object format is {state = string, key_name = string}. Valid values of state are: \"ENCRYPTED\"; \"DECRYPTED\". key_name is the name of a CloudKMS key."
  type        = list(object({ state = string, key_name = string }))
  default     = [{ "key_name" : "", "state" : "DECRYPTED" }]
}

variable "datapath_provider" {
  description = "The desired datapath provider for this cluster. By default, DATAPATH_PROVIDER_UNSPECIFIED enables the IPTables-based kube-proxy implementation. ADVANCED_DATAPATH enables Dataplane-V2 feature."
  type        = string
  default     = "DATAPATH_PROVIDER_UNSPECIFIED"
}

variable "default_max_pods_per_node" {
  description = "The maximum number of pods to schedule per node"
  type        = number
  default     = 110
}

variable "deletion_protection" {
  description = "Whether or not to allow Terraform to destroy the cluster."
  type        = bool
  default     = true
}

variable "deploy_using_private_endpoint" {
  description = "A toggle for Terraform and kubectl to connect to the master's internal IP address during deployment."
  type        = bool
  default     = false
}

variable "description" {
  description = "The description of the cluster"
  type        = string
  default     = ""
}

variable "disable_default_snat" {
  description = "Whether to disable the default SNAT to support the private use of public IP addresses"
  type        = bool
  default     = false
}

variable "disable_l4_lb_firewall_reconciliation" {
  description = "Disable L4 Load Balancer firewall reconciliation"
  type        = bool
  default     = null
}

variable "disable_legacy_metadata_endpoints" {
  description = "Disable the /0.1/ and /v1beta1/ metadata server endpoints on the node. Changing this value will cause all node pools to be recreated."
  type        = bool
  default     = true
}

variable "dns_allow_external_traffic" {
  description = "(Optional) Controls whether external traffic is allowed over the dns endpoint."
  type        = bool
  default     = null
}

variable "dns_cache" {
  description = "The status of the NodeLocal DNSCache addon."
  type        = bool
  default     = false
}

variable "dns_enable_k8s_tokens_via_dns" {
  description = "(Optional) Controls whether Kubernetes ServiceAccount token authentication is allowed via the DNS endpoint."
  type        = bool
  default     = null
}

variable "enable_binary_authorization" {
  description = "Enable BinAuthZ Admission controller"
  type        = bool
  default     = false
}

variable "enable_cilium_clusterwide_network_policy" {
  description = "Enable Cilium Cluster Wide Network Policies on the cluster"
  type        = bool
  default     = false
}

variable "enable_confidential_nodes" {
  description = "An optional flag to enable confidential node config. Prefer setting confidential_instance_type to explicitly select a technology (SEV, SEV_SNP, or TDX); when only enable_confidential_nodes = true is set, GKE defaults to SEV."
  type        = bool
  default     = false
}

variable "enable_cost_allocation" {
  description = "Enables Cost Allocation Feature and the cluster name and namespace of your GKE workloads appear in the labels field of the billing export to BigQuery"
  type        = bool
  default     = false
}

variable "enable_default_node_pools_metadata" {
  description = "Whether to enable the default node pools metadata key-value pairs such as cluster_name and node_pool"
  type        = bool
  default     = true
}

variable "enable_fqdn_network_policy" {
  description = "Enable FQDN Network Policies on the cluster"
  type        = bool
  default     = null
}

variable "enable_gcfs" {
  description = "Enable image streaming on cluster level."
  type        = bool
  default     = false
}

variable "enable_identity_service" {
  description = "(Optional) Enable the Identity Service component, which allows customers to use external identity providers with the K8S API. NOTE: Starting on July 1, 2025, new Google Cloud organizations that you create won't support Identity Service for GKE."
  type        = bool
  default     = false
}

variable "enable_intranode_visibility" {
  description = "Whether Intra-node visibility is enabled for this cluster. This makes same node pod to pod traffic visible for VPC network"
  type        = bool
  default     = false
}

variable "enable_k8s_beta_apis" {
  description = "(Optional) - List of Kubernetes Beta APIs to enable in cluster."
  type        = list(string)
  default     = []
}

variable "enable_kubernetes_alpha" {
  description = "Whether to enable Kubernetes Alpha features for this cluster. Note that when this option is enabled, the cluster cannot be upgraded and will be automatically deleted after 30 days."
  type        = bool
  default     = false
}

variable "enable_l4_ilb_subsetting" {
  description = "Enable L4 ILB Subsetting on the cluster"
  type        = bool
  default     = false
}

variable "enable_legacy_lustre_port" {
  description = "Set it to true for GKE cluster runs a version earlier than 1.33.2-gke.4780000. Allows the Lustre CSI driver to initialize LNet (the virtual network layer for Lustre kernel module) using port 6988. This flag is required to workaround a port conflict with the gke-metadata-server on GKE nodes"
  type        = bool
  default     = false
}

variable "enable_managed_machine_learning_diagnostics" {
  description = "(beta) Enable Managed Machine Learning Diagnostics on the cluster."
  type        = bool
  default     = null
}

variable "enable_mesh_certificates" {
  description = "Controls the issuance of workload mTLS certificates. When enabled the GKE Workload Identity Certificates controller and node agent will be deployed in the cluster. Requires Workload Identity."
  type        = bool
  default     = false
}

variable "enable_multi_networking" {
  description = "Whether multi-networking is enabled for this cluster"
  type        = bool
  default     = null
}

variable "enable_network_egress_export" {
  description = "Whether to enable network egress metering for this cluster. If enabled, a daemonset will be created in the cluster to meter network egress traffic."
  type        = bool
  default     = false
}

variable "enable_pod_security_policy" {
  description = "enabled - Enable the PodSecurityPolicy controller for this cluster. If enabled, pods must be valid under a PodSecurityPolicy to be created. Pod Security Policy was removed from GKE clusters with version >= 1.25.0."
  type        = bool
  default     = false
}

variable "enable_private_endpoint" {
  description = "Whether the master's internal IP address is used as the cluster endpoint"
  type        = bool
  default     = false
}

variable "enable_private_nodes" {
  description = "Whether nodes have internal IP addresses only"
  type        = bool
  default     = true
}

variable "enable_resource_consumption_export" {
  description = "Whether to enable resource consumption metering on this cluster. When enabled, a table will be created in the resource export BigQuery dataset to store resource consumption data. The resulting table can be joined with the resource usage table or with BigQuery billing export."
  type        = bool
  default     = true
}

variable "enable_secret_manager_addon" {
  description = "Enable the Secret Manager add-on for this cluster"
  type        = bool
  default     = false
}

variable "enable_secret_sync" {
  description = "Enable the Secret Sync add-on for this cluster."
  type        = bool
  default     = false
}

variable "enable_shielded_nodes" {
  description = "Enable Shielded Nodes features on all nodes in this cluster"
  type        = bool
  default     = true
}

variable "enable_tpu" {
  description = "Enable Cloud TPU resources in the cluster. WARNING: changing this after cluster creation is destructive!"
  type        = bool
  default     = false
}

variable "enable_vertical_pod_autoscaling" {
  description = "Vertical Pod Autoscaling automatically adjusts the resources of pods controlled by it"
  type        = bool
  default     = false
}

variable "enterprise_config" {
  description = "(Optional) Enable or disable GKE enterprise. Valid values are STANDARD and ENTERPRISE."
  type        = string
  default     = null
}

variable "filestore_csi_driver" {
  description = "The status of the Filestore CSI driver addon, which allows the usage of filestore instance as volumes"
  type        = bool
  default     = false
}

variable "firewall_inbound_ports" {
  description = "List of TCP ports for admission/webhook controllers. Either flag add_master_webhook_firewall_rules or add_cluster_firewall_rules (also adds egress rules) must be set to true for inbound-ports firewall rules to be applied."
  type        = list(string)
  default     = ["8443", "9443", "15017"]
}

variable "firewall_priority" {
  description = "Priority rule for firewall rules"
  type        = number
  default     = 1000
}

variable "fleet_project" {
  description = "(Optional) Register the cluster with the fleet in this project."
  type        = string
  default     = null
}

variable "fleet_project_grant_service_agent" {
  description = "(Optional) Grant the fleet project service identity the roles/gkehub.serviceAgent and roles/gkehub.crossProjectServiceAgent roles."
  type        = bool
  default     = false
}

variable "gateway_api_channel" {
  description = "The gateway api channel of this cluster. Accepted values are CHANNEL_STANDARD and CHANNEL_DISABLED."
  type        = string
  default     = null
}

variable "gce_pd_csi_driver" {
  description = "Whether this cluster should enable the Google Compute Engine Persistent Disk Container Storage Interface (CSI) Driver."
  type        = bool
  default     = true
}

variable "gcp_public_cidrs_access_enabled" {
  description = "Allow access through Google Cloud public IP addresses"
  type        = bool
  default     = null
}

variable "gcs_fuse_csi_driver" {
  description = "Whether GCE FUSE CSI driver is enabled for this cluster."
  type        = bool
  default     = false
}

variable "gke_auto_upgrade_config_patch_mode" {
  description = "The selected auto-upgrade patch type. Accepted values are: ACCELERATED: Upgrades to the latest available patch version in a given minor and release channel."
  type        = string
  default     = null
}

variable "gke_backup_agent_config" {
  description = "Whether Backup for GKE agent is enabled for this cluster."
  type        = bool
  default     = false
}

variable "grant_registry_access" {
  description = "Grants created cluster-specific service account storage.objectViewer and artifactregistry.reader roles."
  type        = bool
  default     = false
}

variable "horizontal_pod_autoscaling" {
  description = "Enable horizontal pod autoscaling addon"
  type        = bool
  default     = true
}

variable "hpa_profile" {
  description = "Enable the Horizontal Pod Autoscaling profile for this cluster. Values are \"NONE\" and \"PERFORMANCE\"."
  type        = string
  default     = ""
}

variable "http_load_balancing" {
  description = "Enable httpload balancer addon"
  type        = bool
  default     = true
}

variable "identity_namespace" {
  description = "The workload pool to attach all Kubernetes service accounts to. (Default value of enabled automatically sets project-based pool [project_id].svc.id.goog)"
  type        = string
  default     = "enabled"
}

variable "in_transit_encryption_config" {
  description = "Defines the config of in-transit encryption. Valid values are IN_TRANSIT_ENCRYPTION_DISABLED and IN_TRANSIT_ENCRYPTION_INTER_NODE_TRANSPARENT."
  type        = string
  default     = null
}

variable "initial_node_count" {
  description = "The number of nodes to create in this cluster's default node pool."
  type        = number
  default     = 0
}

variable "insecure_kubelet_readonly_port_enabled" {
  description = "Whether or not to set insecure_kubelet_readonly_port_enabled for node pool defaults and autopilot clusters. Note: this can be set at the node pool level separately within node_pools."
  type        = bool
  default     = null
}

variable "ip_endpoints_enabled" {
  description = "(Optional) Controls whether to allow direct IP access. Defaults to true."
  type        = bool
  default     = null
}

variable "ip_masq_link_local" {
  description = "Whether to masquerade traffic to the link-local prefix (169.254.0.0/16)."
  type        = bool
  default     = false
}

variable "ip_masq_resync_interval" {
  description = "The interval at which the agent attempts to sync its ConfigMap file from the disk."
  type        = string
  default     = "60s"
}

variable "ip_range_pods" {
  description = "The _name_ of the secondary subnet ip range to use for pods"
  type        = string
  default     = ""
}

variable "ip_range_services" {
  description = "The _name_ of the secondary subnet range to use for services. If not provided, the default 34.118.224.0/20 range will be used."
  type        = string
  default     = null
}

variable "issue_client_certificate" {
  description = "Issues a client certificate to authenticate to the cluster endpoint. To maximize the security of your cluster, leave this option disabled. Client certificates don't automatically rotate and aren't easily revocable. WARNING: changing this after cluster creation is destructive!"
  type        = bool
  default     = false
}

variable "kubernetes_version" {
  description = "The Kubernetes version of the masters. If set to 'latest' it will pull latest available version in the selected region."
  type        = string
  default     = "latest"
}

variable "logging_enabled_components" {
  description = "List of services to monitor: SYSTEM_COMPONENTS, APISERVER, CONTROLLER_MANAGER, KCP_CONNECTION, KCP_SSHD, KCP_HPA, KCP_VPA, SCHEDULER, and WORKLOADS. Empty list is default GKE configuration."
  type        = list(string)
  default     = []
}

variable "logging_service" {
  description = "The logging service that the cluster should write logs to. Available options include logging.googleapis.com, logging.googleapis.com/kubernetes (beta), and none"
  type        = string
  default     = "logging.googleapis.com/kubernetes"
}

variable "logging_variant" {
  description = "(Optional) The type of logging agent that is deployed by default for newly created node pools in the cluster. Valid values include DEFAULT and MAX_THROUGHPUT."
  type        = string
  default     = null
}

variable "lustre_csi_driver" {
  description = "The status of the Lustre CSI driver addon, which allows the usage of a Lustre instances as volumes"
  type        = bool
  default     = null
}

variable "maintenance_disruption_budget" {
  description = "Minimum time between two control plane upgrades of the same type, as a duration in seconds with an s suffix (for example 2592000s for 30 days). minor_version_disruption_interval applies to minor version upgrades and patch_version_disruption_interval to patch version upgrades."
  type = object({
    minor_version_disruption_interval = optional(string)
    patch_version_disruption_interval = optional(string)
  })
  default = null
}

variable "maintenance_end_time" {
  description = "Time window specified for recurring maintenance operations in RFC3339 format"
  type        = string
  default     = ""
}

variable "maintenance_exclusions" {
  description = "List of maintenance exclusions. A cluster can have up to three"
  type        = list(object({ name = string, start_time = string, end_time = optional(string), exclusion_scope = string, exclusion_end_time_behavior = optional(string) }))
  default     = []
}

variable "maintenance_recurrence" {
  description = "Frequency of the recurring maintenance window in RFC5545 format."
  type        = string
  default     = ""
}

variable "maintenance_start_time" {
  description = "Time window specified for daily or recurring maintenance operations in RFC3339 format"
  type        = string
  default     = "05:00"
}

variable "master_authorized_networks" {
  description = "List of master authorized networks. If none are provided, disallow external access (except the cluster node IPs, which GKE automatically whitelists)."
  type        = list(object({ cidr_block = string, display_name = string }))
  default     = []
}

variable "master_global_access_enabled" {
  description = "Whether the cluster master is accessible globally (from any region) or only within the same region as the private endpoint."
  type        = bool
  default     = true
}

variable "master_ipv4_cidr_block" {
  description = "(Optional) The IP range in CIDR notation to use for the hosted master network."
  type        = string
  default     = null
}

variable "monitoring_auto_monitoring_config_scope" {
  description = "Whether or not to enable GKE Auto-Monitoring. Supported values include: ALL, NONE"
  type        = string
  default     = "NONE"
}

variable "monitoring_enable_managed_prometheus" {
  description = "Configuration for Managed Service for Prometheus. Whether or not the managed collection is enabled."
  type        = bool
  default     = null
}

variable "monitoring_enable_observability_metrics" {
  description = "Whether or not the advanced datapath metrics are enabled."
  type        = bool
  default     = false
}

variable "monitoring_enable_observability_relay" {
  description = "Whether or not the advanced datapath relay is enabled."
  type        = bool
  default     = false
}

variable "monitoring_enabled_components" {
  description = "List of services to monitor: SYSTEM_COMPONENTS, APISERVER, SCHEDULER, CONTROLLER_MANAGER, STORAGE, HPA, POD, DAEMONSET, DEPLOYMENT, STATEFULSET, KUBELET, CADVISOR, DCGM, and JOBSET. In beta provider, WORKLOADS is supported on top of those 12 values. (WORKLOADS is deprecated and removed in GKE 1.24.) KUBELET and CADVISOR are only supported in GKE 1.29.3-gke.1093000 and above. JOBSET is only supported in GKE 1.32.1-gke.1357001 and above. Empty list is default GKE configuration."
  type        = list(string)
  default     = []
}

variable "monitoring_metric_writer_role" {
  description = "The monitoring metrics writer role to assign to the GKE node service account"
  type        = string
  default     = "roles/monitoring.metricWriter"
}

variable "monitoring_service" {
  description = "The monitoring service that the cluster should write metrics to. Automatically send metrics from pods in the cluster to the Google Cloud Monitoring API. VM metrics will be collected by Google Compute Engine regardless of this setting Available options include monitoring.googleapis.com, monitoring.googleapis.com/kubernetes (beta) and none"
  type        = string
  default     = "monitoring.googleapis.com/kubernetes"
}

variable "name" {
  description = "The name of the cluster (required)"
  type        = string
  default     = ""
}

variable "network" {
  description = "The VPC network to host the cluster in (required)"
  type        = string
  default     = ""
}

variable "network_policy" {
  description = "Enable network policy addon"
  type        = bool
  default     = false
}

variable "network_policy_provider" {
  description = "The network policy provider."
  type        = string
  default     = "CALICO"
}

variable "network_project_id" {
  description = "The project ID of the shared VPC's host (for shared vpc support)"
  type        = string
  default     = ""
}

variable "network_tags" {
  description = "(Optional) - List of network tags applied to autopilot and auto-provisioned node pools."
  type        = list(string)
  default     = []
}

variable "network_tier_config" {
  description = "Network tier configuration for the cluster"
  type        = string
  default     = null
}

variable "node_metadata" {
  description = "Specifies how node metadata is exposed to the workload running on the node"
  type        = string
  default     = "GKE_METADATA"
}

variable "node_pools" {
  description = "List of maps containing node pools"
  type        = list(map(any))
  default     = [{ "name" : "default-node-pool" }]
}

variable "node_pools_cgroup_mode" {
  description = "Map of strings containing cgroup node config by node-pool name. Note: GKE is removing cgroup v1 support in 1.35."
  type        = map(string)
  default     = { "all" : "", "default-node-pool" : "" }
}

variable "node_pools_hugepage_size_1g" {
  description = "Map of strings containing hugepage size 1g config by node-pool name"
  type        = map(string)
  default     = { "all" : "", "default-node-pool" : "" }
}

variable "node_pools_hugepage_size_2m" {
  description = "Map of strings containing hugepage size 2m node config by node-pool name"
  type        = map(string)
  default     = { "all" : "", "default-node-pool" : "" }
}

variable "node_pools_labels" {
  description = "Map of maps containing node labels by node-pool name"
  type        = map(map(string))
  default     = { "all" : {}, "default-node-pool" : {} }
}

variable "node_pools_linux_node_configs_sysctls" {
  description = "Map of maps containing linux node config sysctls by node-pool name"
  type        = map(map(string))
  default     = { "all" : {}, "default-node-pool" : {} }
}

variable "node_pools_metadata" {
  description = "Map of maps containing node metadata by node-pool name"
  type        = map(map(string))
  default     = { "all" : {}, "default-node-pool" : {} }
}

variable "node_pools_oauth_scopes" {
  description = "Map of lists containing node oauth scopes by node-pool name"
  type        = map(list(string))
  default     = { "all" : ["https://www.googleapis.com/auth/cloud-platform"], "default-node-pool" : [] }
}

variable "node_pools_resource_labels" {
  description = "Map of maps containing resource labels by node-pool name"
  type        = map(map(string))
  default     = { "all" : {}, "default-node-pool" : {} }
}

variable "node_pools_resource_manager_tags" {
  description = "Map of maps containing resource manager tags by node-pool name"
  type        = map(map(string))
  default     = { "all" : {}, "default-node-pool" : {} }
}

variable "node_pools_tags" {
  description = "Map of lists containing node network tags by node-pool name"
  type        = map(list(string))
  default     = { "all" : [], "default-node-pool" : [] }
}

variable "node_pools_taints" {
  description = "Map of lists containing node taints by node-pool name"
  type        = map(list(object({ key = string, value = string, effect = string })))
  default     = { "all" : [], "default-node-pool" : [] }
}

variable "node_pools_transparent_hugepage_defrag" {
  description = "Map of strings containing transparent hugepage defrag node config by node-pool name"
  type        = map(string)
  default     = { "all" : "", "default-node-pool" : "" }
}

variable "node_pools_transparent_hugepage_enabled" {
  description = "Map of strings containing transparent hugepage enabled node config by node-pool name"
  type        = map(string)
  default     = { "all" : "", "default-node-pool" : "" }
}

variable "non_masquerade_cidrs" {
  description = "List of strings in CIDR notation that specify the IP address ranges that do not use IP masquerading."
  type        = list(string)
  default     = ["10.0.0.0/8", "172.16.0.0/12", "192.168.0.0/16"]
}

variable "notification_config_topic" {
  description = "The desired Pub/Sub topic to which notifications will be sent by GKE. Format is projects/{project}/topics/{topic}."
  type        = string
  default     = ""
}

variable "notification_filter_event_type" {
  description = "Choose what type of notifications you want to receive. If no filters are applied, you'll receive all notification types. Can be used to filter what notifications are sent. Accepted values are UPGRADE_AVAILABLE_EVENT, UPGRADE_EVENT, and SECURITY_BULLETIN_EVENT."
  type        = list(string)
  default     = []
}

variable "parallelstore_csi_driver" {
  description = "Whether the Parallelstore CSI driver Addon is enabled for this cluster."
  type        = bool
  default     = null
}

variable "private_endpoint_subnetwork" {
  description = "The subnetwork to use for the hosted master network."
  type        = string
  default     = null
}

variable "project_id" {
  description = "The project ID to host the cluster in (required)"
  type        = string
  default     = ""
}

variable "ray_operator_config" {
  description = "The Ray Operator Addon configuration for this cluster."
  type = object({
    enabled            = bool
    logging_enabled    = optional(bool, false)
    monitoring_enabled = optional(bool, false)
  })
  default = { "enabled" : false, "logging_enabled" : false, "monitoring_enabled" : false }
}

variable "rbac_binding_config" {
  description = "RBACBindingConfig allows user to restrict ClusterRoleBindings an RoleBindings that can be created."
  type = object({
    enable_insecure_binding_system_unauthenticated = optional(bool, null)
    enable_insecure_binding_system_authenticated   = optional(bool, null)
  })
  default = { "enable_insecure_binding_system_authenticated" : null, "enable_insecure_binding_system_unauthenticated" : null }
}

variable "region" {
  description = "The region to host the cluster in (optional if zonal cluster / required if regional)"
  type        = string
  default     = null
}

variable "regional" {
  description = "Whether is a regional cluster (zonal cluster if set false. WARNING: changing this after cluster creation is destructive!)"
  type        = bool
  default     = true
}

variable "registry_project_ids" {
  description = "Projects holding Google Container Registries. If empty, we use the cluster project. If a service account is created and the grant_registry_access variable is set to true, the storage.objectViewer and artifactregsitry.reader roles are assigned on these projects."
  type        = list(string)
  default     = []
}

variable "release_channel" {
  description = "The release channel of this cluster. Accepted values are UNSPECIFIED, RAPID, REGULAR and STABLE. Defaults to REGULAR."
  type        = string
  default     = "REGULAR"
}

variable "remove_default_node_pool" {
  description = "Remove default node pool while setting up the cluster"
  type        = bool
  default     = false
}

variable "resource_manager_tags" {
  description = "(Optional) - List of resource manager tags applied to autopilot and auto-provisioned node pools. A maximum of 5 tags can be specified. Tags must be in one of these formats: \"tagKeys/{tag_key_id}\"=\"tagValues/{tag_value_id}\", \"{org_id}/{tag_key_name}\"=\"{tag_value_name}\", \"{project_id}/{tag_key_name}\"=\"{tag_value_name}\"."
  type        = map(string)
  default     = {}
}

variable "resource_usage_export_dataset_id" {
  description = "The ID of a BigQuery Dataset for using BigQuery as the destination of resource usage export."
  type        = string
  default     = ""
}

variable "sandbox_enabled" {
  description = "(Beta) Enable GKE Sandbox (Do not forget to set image_type = COS_CONTAINERD to use it)."
  type        = bool
  default     = false
}

variable "security_posture_mode" {
  description = "Security posture mode. Accepted values are DISABLED and BASIC. Defaults to DISABLED."
  type        = string
  default     = "DISABLED"
}

variable "security_posture_vulnerability_mode" {
  description = "Security posture vulnerability mode. Accepted values are VULNERABILITY_DISABLED, VULNERABILITY_BASIC, and VULNERABILITY_ENTERPRISE. Defaults to VULNERABILITY_DISABLED."
  type        = string
  default     = "VULNERABILITY_DISABLED"
}

variable "service_account" {
  description = "The service account to run nodes as if not overridden in node_pools. The create_service_account variable default value (true) will cause a cluster-specific service account to be created. This service account should already exists and it will be used by the node pools. If you wish to only override the service account name, you can use service_account_name variable."
  type        = string
  default     = ""
}

variable "service_account_name" {
  description = "The name of the service account that will be created if create_service_account is true. If you wish to use an existing service account, use service_account variable."
  type        = string
  default     = ""
}

variable "service_external_ips" {
  description = "Whether external ips specified by a service will be allowed in this cluster. Set to null to leave the setting unmanaged."
  type        = bool
  default     = null
}

variable "shadow_firewall_rules_log_config" {
  description = "The log_config for shadow firewall rules. You can set this variable to null to disable logging."
  type = object({
    metadata = string
  })
  default = { "metadata" : "INCLUDE_ALL_METADATA" }
}

variable "shadow_firewall_rules_priority" {
  description = "The firewall priority of GKE shadow firewall rules. The priority should be less than default firewall, which is 1000."
  type        = number
  default     = 999
}

variable "skip_default_node_pool" {
  description = "Create the cluster without a default node pool instead of creating and then removing it. Requires GKE 1.36.4-gke.1469000 or later. When true, remove_default_node_pool and initial_node_count are ignored."
  type        = bool
  default     = false
}

variable "stack_type" {
  description = "The stack type to use for this cluster. Either IPV4 or IPV4_IPV6. Defaults to IPV4."
  type        = string
  default     = "IPV4"
}

variable "stateful_ha" {
  description = "Whether the Stateful HA Addon is enabled for this cluster."
  type        = bool
  default     = false
}

variable "stub_domains" {
  description = "Map of stub domains and their resolvers to forward DNS queries for a certain domain to an external DNS server"
  type        = map(list(string))
  default     = {}
}

variable "subnetwork" {
  description = "The subnetwork to host the cluster in (required)"
  type        = string
  default     = ""
}

variable "timeouts" {
  description = "Timeout for cluster operations."
  type        = map(string)
  default     = {}
}

variable "total_egress_bandwidth_tier" {
  description = "Specifies the total network bandwidth tier for NodePools in the cluster. Valid values are TIER_UNSPECIFIED and TIER_1. Defaults to TIER_UNSPECIFIED."
  type        = string
  default     = null
}

variable "upstream_nameservers" {
  description = "If specified, the values replace the nameservers taken by default from the node\u2019s /etc/resolv.conf"
  type        = list(string)
  default     = []
}

variable "user_managed_keys_config" {
  description = "The User Managed Keys configuration for the cluster."
  type = object({
    aggregation_ca                    = optional(string)
    cluster_ca                        = optional(string)
    control_plane_disk_encryption_key = optional(string)
    etcd_api_ca                       = optional(string)
    etcd_peer_ca                      = optional(string)
    gkeops_etcd_backup_encryption_key = optional(string)
    service_account_signing_keys      = optional(list(string))
    service_account_verification_keys = optional(list(string))
  })
  default = null
}

variable "windows_node_pools" {
  description = "List of maps containing Windows node pools"
  type        = list(map(string))
  default     = []
}

variable "workload_config_audit_mode" {
  description = "(beta) Sets which mode of auditing should be used for the cluster's workloads. Accepted values are DISABLED, BASIC."
  type        = string
  default     = "DISABLED"
}

variable "workload_vulnerability_mode" {
  description = "(beta) Sets which mode to use for Protect workload vulnerability scanning feature. Accepted values are DISABLED, BASIC."
  type        = string
  default     = ""
}

variable "zones" {
  description = "The zones to host the cluster in (optional if regional cluster / required if zonal)"
  type        = list(string)
  default     = []
}
