# Troubleshooting Guide

## Common Issues

### Lambda Function Errors

**Error**: `AccessDeniedException` when publishing to EventBridge
- **Cause**: Lambda execution role missing `events:PutEvents` permission
- **Fix**: Verify IAM role has the EventBridge policy attached; redeploy Terraform/CFN

**Error**: `ResourceNotFoundException` for DynamoDB table
- **Cause**: Table name env var mismatch or table not yet created
- **Fix**: Check `ORDERS_TABLE_NAME` env var matches deployed table name

### Step Functions Failures

**Error**: Execution stuck in `RUNNING` state
- **Cause**: Lambda timeout or downstream service unavailability
- **Fix**: Check CloudWatch logs for the failing Lambda; verify EventBridge rules

**Error**: `States.TaskFailed` on Payment step
- **Cause**: Payment service returned non-200 status
- **Fix**: Check payment service logs; ensure mock/real payment endpoint is reachable

### EventBridge Routing Issues

**Events not reaching Lambda**:
1. Verify event bus name matches in all services
2. Check EventBridge rule pattern matches your event `source` and `detail-type`
3. Enable EventBridge event archive for debugging: `aws events create-archive ...`

### Terraform Issues

**Error**: `Error acquiring the state lock`
- **Cause**: Previous Terraform run crashed or is still running
- **Fix**: `terraform force-unlock <LOCK_ID>` (use with caution)

**Error**: `InvalidClientTokenId`
- **Cause**: AWS credentials expired or missing
- **Fix**: `aws sts get-caller-identity` to verify; refresh credentials

## Useful Debug Commands

```bash
# Check Step Functions execution history
aws stepfunctions get-execution-history \
  --execution-arn <EXECUTION_ARN> \
  --query 'events[?type==`TaskFailed`]'

# Tail Lambda logs
aws logs tail /aws/lambda/order-service --follow

# List EventBridge rules
aws events list-rules --event-bus-name microservices-demo-event-bus

# Check DynamoDB item
aws dynamodb get-item \
  --table-name microservices-demo-orders \
  --key '{"orderId": {"S": "ORD-XXXXX"}}'
```
