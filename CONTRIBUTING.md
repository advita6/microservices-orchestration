# Contributing to Microservices Orchestration

## Getting Started

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/your-feature`
3. Make your changes and test them
4. Submit a pull request

## Project Structure

```
code/
├── cloudformation.yaml       # AWS CloudFormation template
├── cdk-typescript/           # CDK TypeScript implementation
├── cdk-python/               # CDK Python implementation
├── terraform/                # Terraform implementation
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── lambda_functions/     # Lambda function source code
│   ├── step_functions/       # State machine definitions
│   └── monitoring/           # CloudWatch dashboards
└── scripts/                  # Deployment and cleanup scripts
```

## Code Standards

- **Python**: Follow PEP8, add docstrings for all functions
- **TypeScript**: Use strict mode, add JSDoc comments
- **Terraform**: Use modules, tag all resources
- **CloudFormation**: Use parameters for configurable values

## Testing

Before submitting:
- Test Lambda functions locally with SAM CLI
- Validate Terraform: `terraform validate && terraform plan`
- Run CDK tests: `npm test` or `python -m pytest`
- Validate CloudFormation: `aws cloudformation validate-template`
