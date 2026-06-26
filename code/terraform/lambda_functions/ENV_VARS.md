# Lambda Function Environment Variables

All Lambda functions are configured with these environment variables at deploy time:

## Common Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `EVENT_BUS_NAME` | Name of the custom EventBridge event bus | `microservices-demo-event-bus` |
| `ORDERS_TABLE_NAME` | DynamoDB table name for order storage | `microservices-demo-orders` |
| `ENVIRONMENT` | Deployment environment | `dev`, `staging`, `prod` |
| `LOG_LEVEL` | Python logging level | `INFO` |

## Order Service

| Variable | Description |
|----------|-------------|
| `MAX_ORDER_ITEMS` | Maximum items allowed per order (default: 50) |

## Payment Service

| Variable | Description |
|----------|-------------|
| `PAYMENT_TIMEOUT_SECONDS` | Max seconds to wait for payment auth (default: 30) |

## Notification Service

| Variable | Description |
|----------|-------------|
| `SENDER_EMAIL` | SES verified sender email address |
| `SNS_TOPIC_ARN` | ARN of SNS topic for SMS notifications |

## Setting Variables

Variables are set automatically by Terraform/CloudFormation during deployment. To override locally for testing:

```bash
export EVENT_BUS_NAME=local-test-bus
export ORDERS_TABLE_NAME=local-test-orders
export ENVIRONMENT=local
python -c "import order_service; order_service.lambda_handler({}, {})"
```
