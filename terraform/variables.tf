variable "aws_region" {
  description = "AWS Region for Tech Fest infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "Free-tier EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "backend_count" {
  description = "Number of backend web servers (minimum 2)"
  type        = number
  default     = 2
  validation {
    condition     = var.backend_count >= 2
    error_message = "You must launch at least 2 backend servers for load balancing."
  }
}

variable "my_ip_cidr" {
  description = "Your public IP in CIDR format (e.g., 1.2.3.4/32)"
  type        = string
}

variable "key_name" {
  description = "AWS EC2 Key Pair name"
  type        = string
  default     = "techfest-key"
}

variable "private_key_path" {
  description = "Path to .pem key inside WSL Ubuntu"
  type        = string
  default     = "~/.ssh/techfest-key.pem"
}
