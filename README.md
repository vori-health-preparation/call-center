# call-center

I have used terraform to create AWS Connect Customer instance and queues, security profiles, routing profiles inside that using modules I have written in [terraform-aws-modules](https://github.com/vori-health-preparation/terraform-aws-modules) repo. You can visit that repo for module source code.

The instance can be logged in using IAM Identity Center credentials as it has been configured to use SSO login method. The flow inside the instance uses Lambda to lookup customer info by phone number stored in RDS PostgreSQL and greet accordingly.

The lambda function is already created in console and so I used data source to get its details. If you are interested on how it looks like, the latest version is exactly:
```python
import os
import json
import boto3
import psycopg2

# Initialize Secrets Manager client
secrets_client = boto3.client("secretsmanager")

# Cache credentials between Lambda invocations
db_credentials = None


def get_db_credentials():

    global db_credentials

    if db_credentials:
        return db_credentials

    secret_name = os.environ["SECRET_NAME"]

    response = secrets_client.get_secret_value(
        SecretId=secret_name
    )

    db_credentials = json.loads(response["SecretString"])

    return db_credentials


def lambda_handler(event, context):

    phone = event["Details"]["ContactData"]["CustomerEndpoint"]["Address"]

    conn = None

    try:
        # Retrieve database credentials from Secrets Manager
        credentials = get_db_credentials()
        host = os.environ["HOST"]
        port = os.environ["PORT"]
        database = os.environ["DATABASE"]
        username = credentials["username"]
        password = credentials["password"]

        # Connect to PostgreSQL
        conn = psycopg2.connect(
            host=host,
            database=database,
            user=credentials["username"],
            password=credentials["password"],
            port=port,
            sslmode="require",
            connect_timeout=5
        )

        cursor = conn.cursor()

        # Find customer by phone number
        query = """
            SELECT name, status
            FROM customers
            WHERE phone = %s
            LIMIT 1;
        """

        cursor.execute(query, (phone,))

        customer = cursor.fetchone()

        cursor.close()

        if not customer:
            return {
                "found": "false"
            }

        name, status = customer

        return {
            "found": "true",
            "name": name,
            "status": status
        }

    except Exception as e:
        print(f"Error: {str(e)}")
        raise

    finally:
        if conn:
            conn.close()

```

A test data can be:
```json
{
  "Details": {
    "ContactData": {
      "CustomerEndpoint": {
        "Address": "+9779812345678"
      }
    }
  }
}
```

## Commit Convention

Follow [conventional commits](https://www.conventionalcommits.org/en/v1.0.0/#summary) optionally followed by jira backlog id:
```
ci: add terraform workflow (CALL-1)
docs: update README.md
feat(terraform): add initial Terraform config
```
