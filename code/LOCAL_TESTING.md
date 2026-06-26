# Local Testing Guide

## Prerequisites

- AWS SAM CLI
- Docker (for Lambda local testing)
- Python 3.9+
- Node.js 18+

## Testing Lambda Functions Locally

### Install SAM CLI
```bash
pip install aws-sam-cli
```

### Test Order Service
```bash
sam local invoke OrderService \
  --event events/order-created.json \
  --template code/cloudformation.yaml
```

### Sample Events

#### order-created.json
```json
{
  "customerId": "CUST-001",
  "items": [
    { "productId": "PROD-123", "quantity": 2, "price": 29.99 }
  ],
  "shippingAddress": {
    "street": "123 Main St",
    "city": "Seattle",
    "state": "WA",
    "zip": "98101"
  }
}
```

## Integration Testing

Run the full workflow end-to-end after deployment:

```bash
# Trigger an order
aws events put-events --entries file://events/test-order.json

# Check Step Functions execution
aws stepfunctions list-executions \
  --state-machine-arn <STATE_MACHINE_ARN> \
  --status-filter RUNNING
```

## Monitoring

Open CloudWatch dashboard after deployment:
```bash
aws cloudwatch get-dashboard --dashboard-name microservices-demo-dashboard
```
