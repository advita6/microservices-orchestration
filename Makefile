.PHONY: help deploy-tf destroy-tf deploy-cfn deploy-cdk-ts deploy-cdk-py lint test validate

STACK_NAME ?= event-driven-microservices
AWS_REGION ?= us-east-1
ENV ?= dev

help: ## Show this help message
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

validate-tf: ## Validate Terraform configuration
	cd code/terraform && terraform init -backend=false && terraform validate

deploy-tf: ## Deploy via Terraform
	cd code/terraform && terraform init && terraform apply -var="environment=$(ENV)"

destroy-tf: ## Destroy Terraform resources
	cd code/terraform && terraform destroy -var="environment=$(ENV)"

deploy-cfn: ## Deploy via CloudFormation
	aws cloudformation deploy \
		--template-file code/cloudformation.yaml \
		--stack-name $(STACK_NAME) \
		--capabilities CAPABILITY_IAM \
		--region $(AWS_REGION)

deploy-cdk-ts: ## Deploy via CDK TypeScript
	cd code/cdk-typescript && npm install && npx cdk deploy

deploy-cdk-py: ## Deploy via CDK Python
	cd code/cdk-python && pip install -r requirements.txt && cdk deploy

test-cdk-ts: ## Run CDK TypeScript tests
	cd code/cdk-typescript && npm install && npm test

lint-python: ## Lint Python Lambda functions
	flake8 code/terraform/lambda_functions/ --max-line-length 120

lint-tf: ## Lint Terraform files
	cd code/terraform && terraform fmt -check -recursive

clean: ## Remove generated artifacts
	find . -name "*.pyc" -delete
	find . -name "__pycache__" -type d -exec rm -rf {} + 2>/dev/null || true
	rm -rf code/cdk-typescript/cdk.out code/cdk-python/cdk.out
