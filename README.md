# Automatización Vitala

Este proyecto prueba la función de congelar membresías de Vitala. Las validaciones se hacen con Karate, contra un servicio simulado.

## Escenarios

alida con valores límite que se acepten congelaciones de 7 a 60 días, inclusive, y que se rechacen las menores a 7 o mayores a 60. Se prueban 6, 7, 60 y 61 días. Corresponde al hallazgo A.

ejecuta la Lambda dos veces para la misma congelación de 30 días y comprueba que no haya duplicidad: el vencimiento debe pasar del 2027-03-01 al 2027-03-31, una sola vez. Corresponde al hallazgo B.

## Requisitos

- Java 17 o superior
- Maven 3.9 o superior

## Cómo ejecutarlo

```
git clone https://github.com/brayanurrea777-prog/vitala.git
cd vitala
mvn clean test
```

La primera vez necesita internet para descargar Karate.

## Resultado esperado

Deben pasar 5 escenarios: 4 de límites y 1 de la Lambda.

El reporte queda en `target/karate-reports/karate-summary.html`.
