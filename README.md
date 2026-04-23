# ec2-manage

GitHub Actions pipeline to create, start, stop, terminate, and run workloads on an AWS EC2 t2.medium instance in `us-east-1`.

---

## 🔐 Required GitHub Secrets

Go to: `Repo → Settings → Secrets and variables → Actions → New repository secret`

| Secret Name | Description |
|---|---|
| `AWS_ACCESS_KEY_ID` | AWS IAM Access Key |
| `AWS_SECRET_ACCESS_KEY` | AWS IAM Secret Key |
| `AWS_REGION` | Set to `us-east-1` |
| `EC2_KEY_PAIR_NAME` | Name of your AWS Key Pair (e.g. `ec2-manage-key`) |
| `EC2_PRIVATE_KEY` | Full contents of your `.pem` file |

## 📦 Required GitHub Variable (after first create)

Go to: `Repo → Settings → Secrets and variables → Actions → Variables tab`

| Variable Name | Description |
|---|---|
| `EC2_INSTANCE_ID` | Instance ID output from create workflow (e.g. `i-0abc123`) |

---

## 🚀 Workflows

| Workflow | Trigger | Description |
|---|---|---|
| `create-instance.yml` | Manual | Launch a new t2.medium EC2 instance |
| `start-instance.yml` | Manual | Start a stopped instance |
| `stop-instance.yml` | Manual | Stop a running instance (pauses billing) |
| `terminate-instance.yml` | Manual | Permanently destroy the instance |
| `run-pipeline.yml` | Manual | SSH into EC2 and run your platform pipeline |

---

## 📋 Usage Order

1. Add all 5 GitHub Secrets
2. Create a Key Pair in AWS and save the `.pem` contents as `EC2_PRIVATE_KEY`
3. Create a Security Group named `ec2-manage-sg` in AWS (allow port 22)
4. Run `create-instance.yml` → type `create` to confirm
5. Copy the Instance ID from the workflow logs
6. Save it as GitHub Variable `EC2_INSTANCE_ID`
7. Use `start`, `stop`, `terminate`, or `run-pipeline` as needed

---

## 💰 Cost Tips

- **Stop** the instance when not in use — t2.medium On-Demand costs ~$0.0464/hr
- **Terminate** when permanently done to avoid EBS storage charges
- The `run-pipeline.yml` workflow has a built-in option to auto-stop after the pipeline finishes
