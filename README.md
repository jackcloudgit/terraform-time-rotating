# terraform-time-rotating

Produces a rotating timestamp and a stable ID you can plug into `triggers` or
`keepers` blocks to force periodic recreation of downstream resources (secrets,
tokens, snapshots, etc.).

## Usage

```hcl
module "cred_rotation" {
  source  = "app.terraform.io/<YOUR-ORG>/time-rotating/time"
  version = "~> 0.1"

  rotation_days = 30
}

resource "random_password" "db" {
  length  = 32
  special = true

  keepers = {
    rotation = module.cred_rotation.rotation_id
  }
}
```

Every 30 days the `rotation_id` changes, which forces `random_password.db` to
regenerate.

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `rotation_days` | Days between rotations (>= 1). | `number` | `30` |
| `record_run_time` | Also record first-apply timestamp. | `bool` | `true` |

## Outputs

| Name | Description |
|------|-------------|
| `rotation_rfc3339` | Current rotation timestamp (RFC3339). |
| `rotation_id` | Stable ID for use in `triggers` / `keepers`. |
| `run_time_rfc3339` | First-apply timestamp, or `null` when disabled. |

## Requirements

- Terraform `>= 1.5.0`
- `hashicorp/time` `>= 0.11.0, < 1.0.0`
