PASO 0 — prerequisitos
az CLI instalado y autenticado: az login
terraform >= 1.6 instalado (terraform version)
![alt text](image-1.png)

IP pública disponible
![alt text](image-2.png)

PASO 1 — Generar clave SSH y verificar
![alt text](image.png)
 
PASO 2 — Crear backend remoto (Storage Account para Terraform state)

 Generar número aleatorio y definir variables
 ![alt text](image-3.png)

 Crear grupo de recursos
 ![alt text](image-4.png)

Crear cuenta de almacenamiento
![alt text](image-6.png)

Crear contenedor
![alt text](image-7.png)

RG rg-tfstate-lab8-57899
STO sttfstate57899
CONTAINER tfstate

PASO 3 — Crear infra/backend.hcl
![alt text](image-8.png)

PASO 4 — Archivos Terraform principales
modificamos los archivos dentro de INFRA

PASO 5 — Módulos (crea carpetas y archivos)