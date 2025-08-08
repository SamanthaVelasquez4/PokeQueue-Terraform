
variable "subscription_id"{
    type= string
    description= "The azure subscription ID"
}

variable "location"{
    type= string
    description= "The azure location"
    default= "Central US"
}

variable "project"{
    type= string
    description= "The azure project name"
    default= "pokequeuedorian"
}

variable "environment"{
    type= string
    description= "The azure enviroment"
    default= "dev"
}

variable "tags"{
    type = map(string)
    description="A map of tags to apply to group resources"

    default={
        enviroment= "dev"
        date="ago-2025"
        createdBy="Dorian Samantha"
        method="terraform"
    }
}

variable "admin_sql_password"{
    type = string
    description = "Password for sql admin"
}

variable "docker_registry_password"{
    type = string
    description = "Password for docker container"
}