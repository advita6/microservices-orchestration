# Event-Driven Microservices with EventBridge and Step Functions
# This Terraform configuration deploys a complete event-driven microservices architecture
# using Amazon EventBridge for messaging and AWS Step Functions for workflow orchestration

# Data Sources
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# Generate random suffix for unique resource naming
resource "random_id" "suffix" {
  byte_length = 3
}

locals {
  # Common naming convention
  name_prefix = "${var.project_name}-${var.environment}"
  name_suffix = random_id.suffix.hex
  
  # Common tags
  common_tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
    Recipe      = "event-driven-microservices-eventbridge-step-functions"
  })
}

# =============================================================================
# EVENTBRIDGE CONFIGURATION
# =============================================================================

# Custom EventBridge bus for microservices communication
resource "aws_cloudwatch_event_bus" "microservices_bus" {
  name = "${local.name_prefix}-eventbus-${local.name_suffix}"

  tags = merge(local.common_tags, {
    Name        = "${local.name_prefix}-eventbus-${local.name_suffix}"
    Description = "Custom EventBridge bus for microservices communication"
  })
}

# EventBridge rule for order created events
resource "aws_cloudwatch_event_rule" "order_created" {
  name           = "${local.name_prefix}-order-created-rule-${local.name_suffix}"
  description    = "Rule to trigger Step Functions when an order is created"
  event_bus_name = aws_cloudwatch_event_bus.microservices_bus.name

  event_pattern = jsonencode({
    source       = ["order.service"]
    detail-type  = ["Order Created"]
  })

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-order-created-rule-${local.name_suffix}"
  })
}

# EventBridge rule for payment events
resource "aws_cloudwatch_event_rule" "payment_events" {
  name           = "${local.name_prefix}-payment-events-rule-${local.name_suffix}"
  description    = "Rule to handle payment processing events"
  event_bus_name = aws_cloudwatch_event_bus.microservices_bus.name

  event_pattern = jsonencode({
    source       = ["payment.service"]
    detail-type  = ["Payment Processed", "Payment Failed"]
  })

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-payment-events-rule-${local.name_suffix}"
  })
}

# =============================================================================
# DYNAMODB CONFIGURATION
# =============================================================================

# DynamoDB table for order data
resource "aws_dynamodb_table" "orders" {
  name           = "${local.name_prefix}-orders-${local.name_suffix}"
