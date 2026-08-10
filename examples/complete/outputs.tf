output "alarm_burst_balance_too_low" {
  description = "Low burst balance alarm planned by the module."
  value       = module.this.alarm_burst_balance_too_low
}

output "alarm_io_percentage_too_high" {
  description = "High I/O percentage alarm planned by the module."
  value       = module.this.alarm_io_percentage_too_high
}
