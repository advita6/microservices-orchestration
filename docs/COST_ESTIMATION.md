# Cost Estimation

Approximate AWS costs for this microservices architecture at different scales.

## Free Tier Coverage (First 12 months)

| Service | Free Tier | Notes |
|---------|-----------|-------|
| Lambda | 1M requests/month, 400K GB-seconds | Covers dev/test workloads |
| DynamoDB | 25 GB storage, 25 WCU/RCU | Sufficient for small workloads |
| EventBridge | 14M events/month | Custom event bus events free tier eligible |
| Step Functions | 4,000 state transitions/month | Standard Workflows |
| CloudWatch | 10 custom metrics, 5GB logs | Basic monitoring |

## Estimated Monthly Cost at Scale

### Low Volume (10K orders/month)
- Lambda: ~$0.20
- DynamoDB: ~$1.00
- EventBridge: ~$0.01
- Step Functions: ~$0.02
- CloudWatch: ~$3.00
- **Total: ~$4.23/month**

### Medium Volume (1M orders/month)
- Lambda: ~$15.00
- DynamoDB: ~$25.00
- EventBridge: ~$1.00
- Step Functions: ~$2.50
- CloudWatch: ~$10.00
- **Total: ~$53.50/month**

## Cost Optimization Tips

1. **Lambda**: Right-size memory; use Graviton2 ARM for 20% cost reduction
2. **DynamoDB**: Use on-demand billing for unpredictable workloads
3. **CloudWatch**: Set log retention periods
4. **Step Functions**: Use Express Workflows for high-volume short-duration workflows
