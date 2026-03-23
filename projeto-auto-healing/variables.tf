variable "aws_region" {
  description = "Regiao da AWS onde os recursos serao criados"
  type        = string
}

variable "project_name" {
  description = "Nome do Projeto/Cliente"
  type        = string
}

variable "environment" {
  description = "Ambiente (ex: Dev, QA, Prod)"
  type        = string
}

variable "alert_email" {
  description = "E-mail da equipe de NOC/SRE para receber alertas"
  type        = string
  sensitive   = true
}