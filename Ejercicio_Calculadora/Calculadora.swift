import Foundation

print("===== CALCULADORA SWIFT =====")

print("Ingrese el primer número:")
let numero1 = Double(readLine()!)!

print("Ingrese el segundo número:")
let numero2 = Double(readLine()!)!

print("""
Seleccione una operación:
1. Suma
2. Resta
3. Multiplicación
4. División
5. Potencia
6. Raíz Cuadrada
""")

let opcion = Int(readLine()!)!

switch opcion {

case 1:
    print("Resultado = \(numero1 + numero2)")

case 2:
    print("Resultado = \(numero1 - numero2)")

case 3:
    print("Resultado = \(numero1 * numero2)")

case 4:
    if numero2 != 0 {
        print("Resultado = \(numero1 / numero2)")
    } else {
        print("Error: División entre cero")
    }

case 5:
    print("Resultado = \(pow(numero1, numero2))")

case 6:
    if numero1 >= 0 {
        print("Resultado = \(sqrt(numero1))")
    } else {
        print("No existe raíz cuadrada real")
    }

default:
    print("Opción inválida")
}