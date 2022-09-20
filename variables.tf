variable "efs_id" {
  type        = string
  description = "EFS ID"
}

variable "alarm_name_prefix" {
  type        = string
  default     = ""
  description = "Alarm name prefix"
}

variable "evaluation_period" {
  type        = string
  default     = "5"
  description = "The evaluation period over which to use when triggering alarms."
}

variable "statistic_period" {
  type        = string
  default     = "60"
  description = "The number of seconds that make each statistic period."
}

variable "sns_topic_arn" {
  description = "A list of ARNs (i.e. SNS Topic ARN) to notify on alerts"
  type        = list(string)
}

variable "tags" {
  description = "(Optional) A map of tags to assign to the all resources"
  type        = map(string)
  default     = {}
}

variable "burst_balance_too_low-priority" {
  description = "Priority of alarm"
  default     = "P2"
  type        = string
}

variable "io_percentage_too_high-priority" {
  description = "Priority of alarm"
  default     = "P3"
  type        = string
}

variable "throughput_utilization-priority" {
  description = "Priority of alarm"
  default     = "P2"
  type        = string
}
