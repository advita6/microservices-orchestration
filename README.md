# Microservices Orchestration with EventBridge

An event-driven microservices architecture on AWS using EventBridge, Step Functions, Lambda, and DynamoDB.

## Architecture

- **EventBridge**: Custom event bus for decoupled messaging
- **Step Functions**: Workflow orchestration for order processing
- **Lambda**: Microservices (Order, Payment, Inventory, Notification)
- **DynamoDB**: Order data persistence
- **CloudWatch**: Logging and monitoring

## Implementations

- CloudFormation (YAML)
- CDK TypeScript
- CDK Python  
- Terraform

## Quick Start

See `code/README.md` for setup instructions.

## CI/CD

This project uses GitHub Actions for:
- Terraform validation and format checking
- CloudFormation linting with cfn-lint
- CDK TypeScript unit tests
- Python security scanning with Bandit
- IaC security scanning with Checkov

## Cost

See `docs/COST_ESTIMATION.md` for detailed AWS cost breakdown.

## Contributing

See `CONTRIBUTING.md` for development guidelines.

## License

MIT License
