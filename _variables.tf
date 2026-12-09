variable "name" {
  description = "Name of the run task: task definition family <cluster_name>-<name>, log group, security group and policy names"
}

variable "cluster_name" {
  description = "Name of the existing ECS cluster the runs start in"
}

variable "vpc_id" {
  description = "VPC of the runs' security group"
}

variable "image" {
  description = "Image the task definition runs. A moving tag such as :stage is pulled at each run"
}

variable "cpu" {
  default     = 1024
  description = "Fargate task CPU units"
}

variable "memory" {
  default     = 4096
  description = "Fargate task memory (MiB)"
}

variable "ephemeral_storage" {
  default     = 21
  description = "GiB of task storage (Fargate minimum 21), mounted read-write at /data"
}

variable "cpu_architecture" {
  default     = "X86_64"
  description = "X86_64 or ARM64"
}

variable "static_variables" {
  default     = {}
  description = "Environment for every run. The starting app adds per-run values as container overrides"
}

variable "execution_role_name" {
  description = "Name of the execution role to create (image pull and logs)"
}

variable "task_role_name" {
  description = "Name of the task role to create. It has no permissions: a run reaches only what the credentials its starter passes allow"
}

variable "started_by_roles" {
  default     = []
  description = "Names of existing task roles allowed to start runs (ecs:RunTask on this family in this cluster), describe or stop them, and pass this task's roles"
}

variable "cloudwatch_logs_retention" {
  default     = 7
  description = "Days to keep run logs"
}
