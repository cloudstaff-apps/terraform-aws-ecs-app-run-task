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
<!--- END_TF_DOCS --->
