# call-center

I have used terraform to create AWS Connect Customer instance and queues, security profiles, routing profiles inside that using modules I have written in [terraform-aws-modules](https://github.com/vori-health-preparation/terraform-aws-modules) repo. You can visit that repo for module source code.

The instance can be logged in using IAM Identity Center credentials as it has been configured to use SSO login method. The flow inside the instance uses Lambda to lookup customer info by phone number stored in RDS PostgreSQL and greet accordingly.

## Commit Convention

Follow [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/#summary) optionally followed by jira backlog id:
```
ci: add terraform workflow (CALL-1)
docs: update README.md
feat(terraform): add initial Terraform config
```
