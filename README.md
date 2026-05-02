# ProyectoU2_Tests_RobotFramework

Proyecto de pruebas automatizadas usando **Robot Framework** y **SeleniumLibrary** sobre la página:

https://the-internet.herokuapp.com/

# Integrantes
Saul Isaac Apodaca Baldenegro 00000252020
Camila Zubía Higuera 00000244825
Ari Raul Montoya Navarro 00000252825
Jorge Cuevas Gastelum 00000252274
Isaias Coronado 00000252252

## Requisitos

Antes de ejecutar las pruebas se necesita tener instalado:

- Python 3
- pip
- Microsoft Edge (en caso de preferir otro navegador cambiarlo en las variables)
- Robot Framework
- SeleniumLibrary

## Crear entorno virtual

En Windows:

```bash
python -m venv venv
pip install robotframework robotframework-seleniumlibrary
```
## Cómo ejecutar las pruebas

1. Activa el entorno virtual (si no lo tienes activo):
   - En Windows:
     bash
     venv\Scripts\activate
     
   - En macOS/Linux:
     bash
     source venv/bin/activate
     

2. Ejecuta la suite de pruebas con Robot Framework. Puedes usar el siguiente comando para correr todas las pruebas y guardar los resultados en la carpeta Resultados:
   ```bash
   robot -d Resultados Tests/test.robot
