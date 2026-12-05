// Licencia
// SPDX-License-Identifier: MIT

// Version
pragma solidity 0.8.24;


// Contracto
contract Calculadora {

// variables
// modicadores o interceptores
modifier soloPositivos(int256 a, int256 b) {
	require(a > 0 && b > 0, "Los numeros deben ser positivos");
	_;
}
// eventos
event SumaRealizada(int256 numero1, int256 numero2, int256 resultado);


// funciones external
function sumar(int256 a, int256 b) external soloPositivos(a, b) returns (int256) {
	int256 resultado = a + b;
	emit SumaRealizada(a, b, resultado);
	return resultado;
}

function restar(int256 a, int256 b) external pure soloPositivos(a, b) returns (int256) {
	return a - b;
}

function multiplicar(int256 a, int256 b) external pure soloPositivos(a, b) returns (int256) {
	return a * b;
}

function dividir(int256 a, int256 b) external pure soloPositivos(a, b) returns (int256) {
	return a / b;
}


// funciones internal
//palabra (function) + nombre + argumentos + visibilidad/mutabilidad + modificadores + tipo de retorno











}