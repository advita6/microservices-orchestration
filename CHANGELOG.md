# Changelog

All notable changes to this project are documented here.

## [Unreleased]

### Added
- GitHub Actions CI/CD pipeline
- Security scanning with Checkov and Bandit
- Local testing guide with SAM CLI
- Sample EventBridge event payloads

## [1.0.0] - 2024-01-15

### Added
- Initial architecture with EventBridge custom event bus
- Step Functions order processing state machine
- Lambda microservices: Order, Inventory, Payment, Notification
- DynamoDB order persistence table
- CloudFormation IaC template
- CDK TypeScript implementation
- CDK Python implementation
- Terraform implementation
- CloudWatch monitoring dashboard
- Deployment and destroy shell scripts
- Architecture Decision Records (ADRs)

### Infrastructure
- IAM roles with least-privilege policies
- CloudWatch log groups for all Lambda functions
- EventBridge rules for service-to-service routing
- Step Functions error handling and retry configuration
