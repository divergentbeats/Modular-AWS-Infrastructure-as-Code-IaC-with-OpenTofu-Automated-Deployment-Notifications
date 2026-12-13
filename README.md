# Deployment of S3 and lambda function using opentofu, with automated email notification

Personal OpenTofu labs for real AWS (S3 and Lambda). Uses the `lab-personal` AWS CLI profile so your default or internship credentials stay untouched. After each lab creates its main resource, `terraform_data` runs `scripts/notify.py` to email you via Gmail SMTP (Apprise).

## Prerequisites

- [OpenTofu](https://opentofu.org/) (`tofu` on your PATH)
- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- Python 3.10+

## One-time setup

### Python dependencies

```bash
pip install apprise python-dotenv
```

### AWS profile

Configure a dedicated profile (not your default):

```bash
aws configure --profile lab-personal
```

Enter the access key, secret key, and default region for your personal lab account when prompted.

### Email notifications

Copy the example env file and fill in Gmail credentials (use a [Google App Password](https://support.google.com/accounts/answer/185833), not your main password):

```bash
cp .env.example .env
```

Edit `.env`:

- `SMTP_USER` — Gmail address used to send
- `SMTP_APP_PASSWORD` — Gmail app password
- `RECIPIENT_EMAIL` — where deployment emails are delivered

## Project layout

```
devops-lab-opentofu/
├── scripts/notify.py
├── modules/
│   ├── s3-bucket/
│   └── lambda-function/
└── labs/
    ├── lab1-s3/
    └── lab2-lambda/
```

## Lab 1 — S3 bucket

Edit `labs/lab1-s3/terraform.tfvars` and set `bucket_name` to a **globally unique** name.

```bash
cd labs/lab1-s3
tofu init
tofu plan
tofu apply
```

Destroy when finished:

```bash
tofu destroy
```

## Lab 2 — Lambda function

Optionally edit `labs/lab2-lambda/terraform.tfvars` (`function_name`).

```bash
cd labs/lab2-lambda
tofu init
tofu plan
tofu apply
```

Destroy when finished:

```bash
tofu destroy
```

## Security notes

S3 modules follow academy-style defaults: AES256 encryption, public access blocked, ownership enforced, and a bucket policy that denies non-TLS access. Lambda uses an execution role with only `AWSLambdaBasicExecutionRole` (CloudWatch Logs) unless you extend the module.

## Cursor workspace

Open **`~/devops-lab-opentofu`** as the workspace root in Cursor so project rules in `.cursor/rules/project.mdc` apply everywhere.
