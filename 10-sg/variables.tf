variable "project_name" {
    default = "roboshop"
}

variable "environment" {
    default = "dev"  
}

variable "sg_name" {
  default = [
    
        # Databases
        "mongodb", "redis", "mysql", "rabbitmq",
        
        # Backend
        "catalogue", "user", "cart", "payment", "shipping",

        # Frontend
        "frontend",

        # Bastion Host
        "bastion"  ,

        # Frontend-lb
        "frontend_alb",

        # Backend ALB
        "backend_alb"
    ]
}