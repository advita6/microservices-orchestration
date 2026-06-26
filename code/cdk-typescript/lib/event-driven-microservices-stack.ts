import * as cdk from 'aws-cdk-lib';
import { Construct } from 'constructs';
import * as dynamodb from 'aws-cdk-lib/aws-dynamodb';
import * as events from 'aws-cdk-lib/aws-events';
import * as targets from 'aws-cdk-lib/aws-events-targets';
import * as iam from 'aws-cdk-lib/aws-iam';
import * as lambda from 'aws-cdk-lib/aws-lambda';
import * as logs from 'aws-cdk-lib/aws-logs';
import * as stepfunctions from 'aws-cdk-lib/aws-stepfunctions';
import * as tasks from 'aws-cdk-lib/aws-stepfunctions-tasks';
import * as cloudwatch from 'aws-cdk-lib/aws-cloudwatch';
import * as path from 'path';

export interface EventDrivenMicroservicesStackProps extends cdk.StackProps {
  projectName: string;
  environment: string;
}

/**
 * Stack implementing event-driven microservices architecture using EventBridge and Step Functions
 * 
 * This stack creates:
 * - Custom EventBridge event bus for decoupled messaging
 * - Lambda functions implementing Order, Payment, Inventory, and Notification services
 * - Step Functions state machine for order processing workflow orchestration
 * - DynamoDB table for order data persistence
 * - IAM roles with least privilege permissions
 * - CloudWatch dashboard for monitoring and observability
 * - EventBridge rules for event routing
 */
export class EventDrivenMicroservicesStack extends cdk.Stack {
  constructor(scope: Construct, id: string, props: EventDrivenMicroservicesStackProps) {
    super(scope, id, props);

    const { projectName, environment } = props;

    // Generate unique suffix for resource names
    const uniqueSuffix = this.node.addr.substring(0, 8);

    // =============================================================================
    // DynamoDB Table for Order Data
    // =============================================================================
    
    const ordersTable = new dynamodb.Table(this, 'OrdersTable', {
      tableName: `${projectName}-orders-${uniqueSuffix}`,
      partitionKey: {
        name: 'orderId',
        type: dynamodb.AttributeType.STRING,
      },
      sortKey: {
        name: 'customerId',
        type: dynamodb.AttributeType.STRING,
      },
      billingMode: dynamodb.BillingMode.PROVISIONED,
      readCapacity: 5,
      writeCapacity: 5,
      removalPolicy: cdk.RemovalPolicy.DESTROY, // For demo purposes
      pointInTimeRecovery: true,
    });

    // Add Global Secondary Index for customer-based queries
    ordersTable.addGlobalSecondaryIndex({
      indexName: 'CustomerId-Index',
      partitionKey: {
        name: 'customerId',
        type: dynamodb.AttributeType.STRING,
      },
      readCapacity: 5,
      writeCapacity: 5,
      projectionType: dynamodb.ProjectionType.ALL,
    });

    // =============================================================================
    // EventBridge Custom Event Bus
    // =============================================================================
    
    const eventBus = new events.EventBus(this, 'OrderProcessingEventBus', {
      eventBusName: `${projectName}-eventbus-${uniqueSuffix}`,
      description: 'Custom event bus for order processing microservices communication',
    });

    // =============================================================================
    // IAM Roles
    // =============================================================================
    
    // Lambda execution role with DynamoDB and EventBridge permissions
    const lambdaExecutionRole = new iam.Role(this, 'LambdaExecutionRole', {
      roleName: `${projectName}-lambda-role-${uniqueSuffix}`,
      assumedBy: new iam.ServicePrincipal('lambda.amazonaws.com'),
      managedPolicies: [
        iam.ManagedPolicy.fromAwsManagedPolicyName('service-role/AWSLambdaBasicExecutionRole'),
      ],
      inlinePolicies: {
        DynamoDBAccess: new iam.PolicyDocument({
          statements: [
            new iam.PolicyStatement({
              effect: iam.Effect.ALLOW,
              actions: [
                'dynamodb:GetItem',
                'dynamodb:PutItem',
