output "backend_public_ips" {
  description = "Public IPs of the backend web servers"
  value       = aws_instance.backend[*].public_ip
}

output "backend_private_ips" {
  description = "Private IPs of the backend web servers (used by Load Balancer)"
  value       = join(",", aws_instance.backend[*].private_ip)
}

output "load_balancer_url" {
  description = "Open this URL in your browser to test load balancing"
  value       = "http://${aws_instance.frontend_lb.public_ip}"
}
