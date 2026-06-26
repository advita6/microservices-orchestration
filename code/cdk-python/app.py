#!/usr/bin/env python3
"""
CDK Python Application for Event-Driven Microservices with EventBridge and Step Functions

This application deploys a complete event-driven microservices architecture using:
- Amazon EventBridge for decoupled messaging
- AWS Step Functions for workflow orchestration
- AWS Lambda for microservices implementation
- Amazon DynamoDB for data persistence
- CloudWatch for monitoring and observability

The architecture demonstrates modern serverless patterns including:
- Event-driven communication
- Saga pattern for distributed transactions
- Error handling and retry logic
- Comprehensive monitoring and logging
"""

import os
from typing import Dict, Any
from aws_cdk import (
    App,
    Stack,
    StackProps,
    Duration,
    RemovalPolicy,
    CfnOutput,
    aws_events as events,
    aws_events_targets as targets,
    aws_stepfunctions as sfn,
    aws_stepfunctions_tasks as tasks,
    aws_lambda as _lambda,
    aws_dynamodb as dynamodb,
    aws_iam as iam,
    aws_logs as logs,
    aws_cloudwatch as cloudwatch,
    Tags,
)
from constructs import Construct


class EventDrivenMicroservicesStack(Stack):
    """
    CDK Stack for Event-Driven Microservices Architecture
    
    This stack creates a complete event-driven microservices solution with:
    - Custom EventBridge bus for event routing
    - Lambda-based microservices (Order, Payment, Inventory, Notification)
    - Step Functions workflow for business process orchestration
    - DynamoDB table for data persistence
    - CloudWatch dashboard for monitoring
    """

    def __init__(self, scope: Construct, construct_id: str, **kwargs) -> None:
        super().__init__(scope, construct_id, **kwargs)

        # Configuration
        self.project_name = "microservices-demo"
        self.environment = "development"
        
        # Create foundational resources
        self.dynamodb_table = self._create_dynamodb_table()
        self.custom_event_bus = self._create_custom_event_bus()
        
        # Create Lambda-based microservices
        self.lambda_functions = self._create_lambda_functions()
        
        # Create Step Functions workflow
        self.state_machine = self._create_step_functions_workflow()
        
        # Create EventBridge rules and targets
        self._create_eventbridge_rules()
        
        # Create monitoring resources
        self._create_monitoring_dashboard()
        
        # Add tags to all resources
        self._add_tags()
        
        # Create outputs
        self._create_outputs()

    def _create_dynamodb_table(self) -> dynamodb.Table:
        """
        Create DynamoDB table for order data storage
        
        The table uses a composite primary key (orderId + customerId) for efficient
        queries and includes a Global Secondary Index for customer-based lookups.
        """
        table = dynamodb.Table(
            self, "OrdersTable",
            table_name=f"{self.project_name}-orders",
            partition_key=dynamodb.Attribute(
                name="orderId",
                type=dynamodb.AttributeType.STRING
            ),
            sort_key=dynamodb.Attribute(
                name="customerId", 
                type=dynamodb.AttributeType.STRING
            ),
            billing_mode=dynamodb.BillingMode.PROVISIONED,
            read_capacity=5,
            write_capacity=5,
            removal_policy=RemovalPolicy.DESTROY,  # For demo purposes
            point_in_time_recovery=True,
        )
        
        # Add Global Secondary Index for customer queries
        table.add_global_secondary_index(
            index_name="CustomerId-Index",
            partition_key=dynamodb.Attribute(
                name="customerId",
                type=dynamodb.AttributeType.STRING
            ),
            read_capacity=5,
            write_capacity=5,
            projection_type=dynamodb.ProjectionType.ALL,
        )
        
        return table
