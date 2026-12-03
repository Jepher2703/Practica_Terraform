variable "virginia_cidr" {
    description = "CIDR Virginia"
    type = string
}

/* variable "public_subnet_virginia_cidr" {
    description = "CIDR puplic subnet"
    type = string
    sensitive = true
}

variable "private_subnet_virginia_cidr" {
    description = "CIDR private subnet"
    type = string
    sensitive = true
} */

variable "subnets" {
    description = "lista de subnets"
    type = list(string)
}

variable "tags" {
    description = "Tags del proyecto"
    type = map(string)
}

variable "sg_ingress_cidr" {
    description = "CIDR para el ingreso de tráfico SSH"
    type = string
}

variable "ec2_spacs" {
    description = "Especificaciones de la instancia EC2"
    type = map(string)
}

variable "monitoring_instance" {
    description = "Indicador de si se debe crear la instancia de monitoreo"
    type = number
}

variable "ingress_ports_list" {
    description = "Lista de puertos web de ingreso para el grupo de seguridad (no incluir 22)"
    type = list(number)

    validation {
        condition     = !contains(var.ingress_ports_list, 22)
        error_message = "El puerto 22 no va aqui: usa ssh_allowed_cidrs para permitir SSH solo desde IPs autorizadas."
    }
}

variable "ssh_allowed_cidrs" {
    description = "CIDRs autorizados para SSH (p. ej. [\"TU_IP/32\"]). Vacio = sin SSH; acceso por SSM"
    type        = list(string)
    default     = []

    validation {
        condition     = !contains(var.ssh_allowed_cidrs, "0.0.0.0/0")
        error_message = "No se permite SSH desde 0.0.0.0/0. Usa una IP o rango especifico."
    }
}

variable "access_key" {
    description = "AWS access key (definir como variable sensible en Terraform Cloud)"
    type        = string
    sensitive   = true
}

variable "secret_key" {
    description = "AWS secret key (definir como variable sensible en Terraform Cloud)"
    type        = string
    sensitive   = true
}