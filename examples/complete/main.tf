module "this" {
  source = "../../"

  efs_id            = "fs-0123456789abcdef0"
  alarm_name_prefix = "example"
  evaluation_period = "5"
  statistic_period  = "60"
  sns_topic_arn     = ["arn:aws:sns:us-east-1:123456789012:example"]
  tags = {
    Example = "complete"
  }
}
