variable "account_id" {
  description = "The AWS account ID"
  type        = string
  default     = "433009514177"
}

variable "aws_region" {
  type        = string
  description = "AWS Region"
  default     = "us-east-1"
}

variable "app_name" {
  description = "Application Name"
  type        = string
  default     = "oneproject"
}

variable "environment" {
  description = "Environment Name"
  type        = string
  default     = "sandbox"
}

variable "cluster_name" {
  description = "Name of cluster"
  type        = string
  default     = "oneproject-sandbox"
}

variable "domain_name" {
  type    = string
  default = "sixfeetup.com"
}

variable "api_domain_name" {
  type    = string
  default = "api.sixfeetup.com"
}

variable "cluster_domain_name" {
  type    = string
  default = "k8s.sixfeetup.com"
}

variable "nextjs_domain_name" {
  type    = string
  default = "nextjs.sixfeetup.com"
}

variable "argocd_domain_name" {
  type    = string
  default = "argocd.sixfeetup.com"
}


variable "prometheus_domain_name" {
  type    = string
  default = "prometheus.sixfeetup.com"
}

variable "kubernetes_version" {

  description = "Kubernetes version to use for the cluster, if not set the k8s version shipped with the talos sdk or k3s version will be used"
  type        = string
  default     = null
}

variable "control_plane" {
  description = "Info for control plane that will be created"
  type = object({
    instance_type      = optional(string, "t3a.medium")
    ami_id             = optional(string, null)
    num_instances      = optional(number, 3)
    config_patch_files = optional(list(string), [])
    tags               = optional(map(string), {})
  })

  validation {
    condition     = var.control_plane.ami_id != null ? (length(var.control_plane.ami_id) > 4 && substr(var.control_plane.ami_id, 0, 4) == "ami-") : true
    error_message = "The ami_id value must be a valid AMI id, starting with \"ami-\"."
  }

  default = {}
}

variable "cluster_vpc_cidr" {
  description = "The IPv4 CIDR block for the VPC."
  type        = string
  default     = "172.16.0.0/16"
}



variable "repo_name" {
  type    = string
  default = "oneproject"
}

variable "repo_url" {
  type    = string
  default = "git@github.com:the-julianson/oneproject.git"
}


variable "frontend_ecr_repo" {
  description = "The Frontend ECR repository name"
  type        = string
  default     = "oneproject-sandbox-frontend"
}


variable "backend_ecr_repo" {
  description = "The backend ECR repository name"
  type        = string
  default     = "oneproject-sandbox-backend"
}

variable "admin_allowed_ips" {
  description = "A list of CIDR blocks that are allowed to access the kubernetes api"
  type        = string
  default     = "0.0.0.0/0"
}

variable "tags" {
  type    = map(string)
  default = {}
}
