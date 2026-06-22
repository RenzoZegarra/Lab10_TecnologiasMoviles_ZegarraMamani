import SwiftUI

struct ContentView: View {
    
    @State private var numero1 = ""
    @State private var numero2 = ""
    @State private var resultado = ""
    
    var body: some View {
        
        VStack(spacing: 15) {
            
            Text("Calculadora Swift")
                .font(.largeTitle)
                .padding()
            
            TextField("Número 1", text: $numero1)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            
            TextField("Número 2", text: $numero2)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
            
            Button("Sumar") {
                let n1 = Double(numero1) ?? 0
                let n2 = Double(numero2) ?? 0
                resultado = "\(n1 + n2)"
            }
            
            Button("Restar") {
                let n1 = Double(numero1) ?? 0
                let n2 = Double(numero2) ?? 0
                resultado = "\(n1 - n2)"
            }
            
            Button("Multiplicar") {
                let n1 = Double(numero1) ?? 0
                let n2 = Double(numero2) ?? 0
                resultado = "\(n1 * n2)"
            }
            
            Button("Dividir") {
                let n1 = Double(numero1) ?? 0
                let n2 = Double(numero2) ?? 0
                
                if n2 != 0 {
                    resultado = "\(n1 / n2)"
                } else {
                    resultado = "Error: División por cero"
                }
            }
            
            Button("Potencia") {
                let n1 = Double(numero1) ?? 0
                let n2 = Double(numero2) ?? 0
                
                resultado = "\(pow(n1, n2))"
            }
            
            Button("Raíz Cuadrada") {
                let n1 = Double(numero1) ?? 0
                
                if n1 >= 0 {
                    resultado = "\(sqrt(n1))"
                } else {
                    resultado = "No existe raíz real"
                }
            }
            
            Divider()
            
            Text("Resultado")
                .font(.headline)
            
            Text(resultado)
                .font(.title2)
                .padding()
            
            Spacer()
        }
        .padding()
    }
}