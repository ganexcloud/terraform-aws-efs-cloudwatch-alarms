# Terraform AWS EFS CloudWatch Alarms

Este módulo cria três alarmes de métricas do Amazon CloudWatch para um sistema de arquivos EFS:
saldo de burst baixo, percentual de I/O alto e utilização de throughput.

O módulo não cria nem gerencia o sistema EFS ou o tópico SNS. Informe os ARNs de notificação em
`sns_topic_arn` e forneça o ID do sistema de arquivos em `efs_id`.

## Exemplo

```hcl
module "efs_cloudwatch_alarms" {
  source = "ganexcloud/efs-cloudwatch-alarms/aws"

  efs_id        = "fs-0123456789abcdef0"
  sns_topic_arn = ["arn:aws:sns:us-east-1:123456789012:alerts"]
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.40.0, < 7.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 5.40.0, < 7.0.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_cloudwatch_metric_alarm.burst_balance_too_low](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.io_percentage_too_high](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_cloudwatch_metric_alarm.throughput_utilization](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_metric_alarm) | resource |
| [aws_iam_account_alias.current](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_account_alias) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_alarm_name_prefix"></a> [alarm\_name\_prefix](#input\_alarm\_name\_prefix) | Alarm name prefix | `string` | `""` | no |
| <a name="input_burst_balance_too_low-priority"></a> [burst\_balance\_too\_low-priority](#input\_burst\_balance\_too\_low-priority) | Priority of alarm | `string` | `"P2"` | no |
| <a name="input_efs_id"></a> [efs\_id](#input\_efs\_id) | EFS ID | `string` | n/a | yes |
| <a name="input_evaluation_period"></a> [evaluation\_period](#input\_evaluation\_period) | The evaluation period over which to use when triggering alarms. | `string` | `"5"` | no |
| <a name="input_io_percentage_too_high-priority"></a> [io\_percentage\_too\_high-priority](#input\_io\_percentage\_too\_high-priority) | Priority of alarm | `string` | `"P3"` | no |
| <a name="input_sns_topic_arn"></a> [sns\_topic\_arn](#input\_sns\_topic\_arn) | A list of ARNs (i.e. SNS Topic ARN) to notify on alerts | `list(string)` | n/a | yes |
| <a name="input_statistic_period"></a> [statistic\_period](#input\_statistic\_period) | The number of seconds that make each statistic period. | `string` | `"60"` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (Optional) A map of tags to assign to the all resources | `map(string)` | `{}` | no |
| <a name="input_throughput_utilization-priority"></a> [throughput\_utilization-priority](#input\_throughput\_utilization-priority) | Priority of alarm | `string` | `"P2"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_alarm_burst_balance_too_low"></a> [alarm\_burst\_balance\_too\_low](#output\_alarm\_burst\_balance\_too\_low) | The CloudWatch Metric Alarm resource block for low Disk Burst Balance |
| <a name="output_alarm_io_percentage_too_high"></a> [alarm\_io\_percentage\_too\_high](#output\_alarm\_io\_percentage\_too\_high) | The CloudWatch Metric Alarm resource block for high IO Percentage |
<!-- END_TF_DOCS -->
