# Contrato Calculadora en Solidity (`Calculadora.sol`)

Contrato inteligente desarrollado en **Solidity (`0.8.24`)** que implementa operaciones aritméticas básicas (`sumar`, `restar`, `multiplicar` y `dividir`) sobre enteros con signo (`int256`), incorporando validación de entradas mediante modificadores y registro de actividad mediante eventos.

## 🚀 Características Principales

* **Validación con Modificadores (`modifier`):** Todas las operaciones utilizan el modificador `soloPositivos` para garantizar que ambos operandos sean estrictamente mayores que cero (`a > 0 && b > 0`), evitando divisiones por cero y valores negativos o nulos de entrada.
* **Registro de Eventos (`event`):** La función `sumar` emite el evento `SumaRealizada` en la *blockchain* con los operandos y el resultado obtenido.
* **Optimización de Gas (`pure`):** Las operaciones de resta, multiplicación y división están declaradas como `pure` al no leer ni modificar el estado del contrato.

## 📂 Estructura del Proyecto

```text
├── Calculadora.sol   # Contrato inteligente con las operaciones aritméticas
└── README.md         # Documentación del proyecto
```

## 🛠️ Especificaciones Técnicas

* **Lenguaje:** Solidity `0.8.24`
* **Licencia:** MIT

### Modificadores

| Modificador | Parámetros | Descripción |
| :--- | :--- | :--- |
| `soloPositivos` | `int256 a, int256 b` | Verifica mediante `require` que `a > 0` y `b > 0`; de lo contrario revierte con `"Los numeros deben ser positivos"`. |

### Eventos

| Evento | Parámetros | Descripción |
| :--- | :--- | :--- |
| `SumaRealizada` | `int256 numero1, int256 numero2, int256 resultado` | Se emite cada vez que se ejecuta exitosamente la función `sumar`. |

### Funciones

| Función | Visibilidad / Mutabilidad | Modificadores | Parámetros y Retorno | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `sumar` | `external` | `soloPositivos(a, b)` | `(int256 a, int256 b) returns (int256)` | Suma `a + b`, emite `SumaRealizada` y devuelve el resultado. |
| `restar` | `external pure` | `soloPositivos(a, b)` | `(int256 a, int256 b) returns (int256)` | Devuelve la resta `a - b` (puede retornar un valor negativo si `b > a`). |
| `multiplicar` | `external pure` | `soloPositivos(a, b)` | `(int256 a, int256 b) returns (int256)` | Devuelve el producto `a * b`. |
| `dividir` | `external pure` | `soloPositivos(a, b)` | `(int256 a, int256 b) returns (int256)` | Devuelve la división entera `a / b`. |

## 📋 Uso Rápido

1. Compilar `Calculadora.sol` usando el compilador **Solidity `0.8.24`** (en Remix, Hardhat o Foundry).
2. Desplegar el contrato en una red local o de pruebas (*testnet*).
3. Invocar cualquiera de las funciones pasando dos números enteros mayores a `0`.

## 📄 Licencia

Este proyecto está bajo la Licencia **MIT**.