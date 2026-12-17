# Respaldo de Archivos en Bash

Script de consola para crear un archivo .tar.gz con una copia fechada de una carpeta. La carpeta de destino debe estar fuera de la carpeta de origen para evitar que el respaldo se incluya a sí mismo.

## Requisitos

- Bash.
- tar y date, disponibles en Linux y macOS.

## Uso

~~~sh
bash backup.sh CARPETA_ORIGEN [CARPETA_DESTINO]
~~~

Ejemplo con destino explícito:

~~~sh
bash backup.sh ./documentos ./respaldos
~~~

Si omites la carpeta de destino, el archivo se guarda en ./respaldos dentro de tu directorio actual. Cada respaldo incluye fecha, hora y un identificador del proceso en su nombre.

## Restaurar un respaldo

Crea una carpeta vacía y extrae el archivo .tar.gz en ella:

~~~sh
mkdir -p ./restauracion
tar -xzf ./respaldos/nombre-del-respaldo.tar.gz -C ./restauracion
~~~

## Archivo principal

- backup.sh: valida las rutas y crea el archivo comprimido.

El script no borra ni modifica la carpeta de origen.
