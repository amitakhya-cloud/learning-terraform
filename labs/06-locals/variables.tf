variable "instance_type" {
  description = "EC2 Instance type"
  type        = string
}
variable "region" {
  description = "AWS Region"
  type        = string
}
variable "key_name" {
  description = "AWS Key pair to use"
  type        = string
}
variable "ami_id" {
  description = "AMI ID to use"
  type        = string
}
variable "associate_public_ip_address" {
  description = "Assign a public IP address to EC2 instance"
  type        = bool
}
