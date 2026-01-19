# AWS VPC Deployment with Terraform

Este repositorio implementa el **despliegue de VPCs en AWS usando Terraform**, siguiendo buenas prácticas de Infraestructura como Código (IaC), con **stacks separados por región** y **módulos reutilizables**.

El enfoque evita configuraciones dinámicas peligrosas en providers y prioriza claridad, aislamiento de estado y escalabilidad.

---

## Objetivo

- Desplegar VPCs en AWS de forma consistente
- Separar infraestructura por región
- Reutilizar lógica mediante módulos Terraform
- Mantener estados aislados por stack

---

## Enfoque de arquitectura

- **Un stack por región**
- **Un state por región**
- **El provider define la región**
- **Los módulos no deciden región**

Estructura simple, predecible y fácil de automatizar.

---

## Estructura del proyecto

```
aws_vpc_deploy/
├── modules/
│   └── vpc_aws/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── environments/
│   └── dev/
│       ├── ohio/
│       │   ├── backend.tf
│       │   ├── providers.tf
│       │   ├── main.tf
│       │   ├── variables.tf
│       │   ├── outputs.tf
│       │   └── dev.auto.tfvars
│       │
│       └── virginia/
│           ├── backend.tf
│           ├── providers.tf
│           ├── main.tf
│           ├── variables.tf
│           ├── outputs.tf
│           └── dev.auto.tfvars
│
├── .gitignore
└── README.md
```

---

Requisitos

- Terraform ~> 6.0
- AWS CLI configurado (aws configure)
- Backend remoto (S3 recomendado)

---

Buenas prácticas aplicadas

- Infraestructura declarativa
- Stacks por región
- State aislado
- Tipado estricto de variables
- Módulos reutilizables
- Sin lógica dinámica en providers