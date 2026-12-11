# terraform-aws-ecs-app-run-task

One-off Fargate tasks that an app starts itself with `ecs:RunTask`, with no ECS service. It is used by the
infra-cloudstaff-*-platform repos for `ecs.run_tasks`, next to terraform-aws-ecs-app (services behind the ALB),
terraform-aws-ecs-app-worker (services without an ALB) and terraform-aws-ecs-app-scheduler (EventBridge cron tasks).

The following resources are created:

 - ECS task definition `<cluster_name>-<name>`: Fargate, `awsvpc`, read-only root filesystem, task storage mounted at `/data`.
   Each run is its own Fargate VM, so runs never share a kernel with each other or with the cluster's EC2 tasks.
 - Execution role (image pull and logs) and a task role with no permissions: a run reaches only what the credentials
   its starter passes allow.
 - CloudWatch log group `/ecs/<cluster_name>/<name>`.
 - Security group `<cluster_name>-<name>`: outbound only.
 - On each role in `started_by_roles`, an inline policy `run-<name>`: `ecs:RunTask` on this family in this cluster and
   `iam:PassRole` for the two roles above. Nothing else: a run ends itself, so the starter needs no DescribeTasks or
   StopTask (which can't be limited to this family's tasks).

The starting app calls RunTask with the family, launch type FARGATE, the cluster's private subnets and the
`security_group_id` output, and adds per-run environment as container overrides.

<!--- BEGIN_TF_DOCS --->

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.3.0 |

## Providers

| Name | Version |
|------|---------|
| aws | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| cloudwatch\_logs\_retention | Days to keep run logs | `number` | `7` | no |
| cluster\_name | Name of the existing ECS cluster the runs start in | `any` | n/a | yes |
| cpu | Fargate task CPU units | `number` | `1024` | no |
| cpu\_architecture | X86\_64 or ARM64 | `string` | `"X86_64"` | no |
| ephemeral\_storage | GiB of task storage (Fargate minimum 21), mounted read-write at /data | `number` | `21` | no |
| execution\_role\_name | Name of the execution role to create (image pull and logs) | `any` | n/a | yes |
| image | Image the task definition runs. A moving tag such as :stage is pulled at each run | `any` | n/a | yes |
| memory | Fargate task memory (MiB) | `number` | `4096` | no |
| name | Name of the run task: task definition family <cluster\_name>-<name>, log group, security group and policy names | `any` | n/a | yes |
| started\_by\_roles | Names of existing task roles allowed to start runs (ecs:RunTask on this family in this cluster) and pass this task's roles | `list` | `[]` | no |
| static\_variables | Environment for every run. The starting app adds per-run values as container overrides | `map` | `{}` | no |
| task\_role\_name | Name of the task role to create. It has no permissions: a run reaches only what the credentials its starter passes allow | `any` | n/a | yes |
| vpc\_id | VPC of the runs' security group | `any` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| aws\_cloudwatch\_log\_group\_name | n/a |
| execution\_role\_arn | n/a |
| security\_group\_id | n/a |
| task\_definition\_family | n/a |
| task\_role\_arn | n/a |

<!--- END_TF_DOCS --->
