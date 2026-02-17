README.txt

---

PRUEBAS API DEMOBLAZE CON KARATE
INSTRUCCIONES DE EJECUCIÓN PASO A PASO
--------------------------------------

1. DESCRIPCIÓN

Este proyecto automatiza pruebas sobre los servicios REST de autenticación
de la página Demoblaze utilizando Karate Framework.

Servicios probados:

* Signup (registro de usuario)
* Login (inicio de sesión)

---

2. PRERREQUISITOS

Antes de ejecutar el proyecto se debe tener instalado:

* Java JDK 17 
* Maven
* IntelliJ IDEA (recomendado)

Verificar instalación ejecutando:

java -version
mvn -version

---

3. IMPORTAR EL PROYECTO

Paso 1:
Abrir IntelliJ IDEA.

Paso 2:
Seleccionar:
File → Open

Paso 3:
Elegir la carpeta del proyecto.

Paso 4:
Esperar que IntelliJ reconozca el proyecto Maven.

Paso 5:
Hacer clic en:
"Load Maven Changes"
para descargar dependencias.

---

4. ESTRUCTURA DEL PROYECTO

src/test/java

config/
karate-config.js → configuración global

features/
demoblaze.feature → pruebas de registro e incio de sesión


runners/
TestRunner.java → ejecuta todas las pruebas

---

5. EJECUCIÓN DE PRUEBAS DESDE INTELLIJ

Paso 1:
Ir al archivo:

src/test/java/demoblaze/TestRunner.java

Paso 2:
Click derecho sobre el archivo.

Paso 3:
Seleccionar:
Run TestRunner

Paso 4:
Esperar la ejecución completa.

---

6. EJECUCIÓN DESDE TERMINAL 

Abrir terminal en la raíz del proyecto y ejecutar:

mvn clean test

---

7. RESULTADO ESPERADO

En consola debe aparecer:

BUILD SUCCESS

Todos los escenarios deben ejecutarse correctamente.

---

8. VISUALIZAR REPORTES

Karate genera reportes automáticos en:

target/karate-reports/

Abrir archivo:

karate-summary.html

El reporte muestra:

* Request enviados
* Response recibidos
* Estado HTTP
* Tiempo de ejecución
* Escenarios aprobados o fallidos

---

Autor: Jeison Fabián Rojas Orrego
