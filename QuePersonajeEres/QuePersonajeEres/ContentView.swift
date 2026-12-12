import SwiftUI

struct ContentView: View {
    @State private var indicePregunta: Int = 0
    @State private var puntajes: [String: Int] = ["Alegria": 0, "Tristeza": 0, "Ira": 0, "Miedo": 0]
    @State private var cuestionarioTerminado: Bool = false
    @State private var emocionResultado: Emocion? = nil

    var body: some View {
        NavigationStack {
            VStack {
                if cuestionarioTerminado {
                    if let emocion = emocionResultado {
                        VStack(spacing: 20) {
                            Text("¡Tu emoción dominante es!")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text(emocion.nombre)
                                .font(.largeTitle)
                                .foregroundColor(colorParaEmocion(emocion.color))
                                .fontWeight(.heavy)
                                .padding()
                                .background(colorParaEmocion(emocion.color).opacity(0.2))
                                .cornerRadius(15)
                            
                            Text(emocion.descripcion)
                                .font(.body)
                                .multilineTextAlignment(.center)
                                .padding()
                            
                            Button("Volver a intentar") {
                                reiniciarCuestionario()
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(colorParaEmocion(emocion.color))
                            .padding(.top)
                        }
                        .padding()
                    }
                } else {
                    let preguntaActual = preguntas[indicePregunta]
                    
                    VStack(alignment: .leading, spacing: 15) {
                        ProgressView(value: Double(indicePregunta + 1), total: Double(preguntas.count))
                            .padding(.bottom)
                            .tint(.blue)
                        
                        Text(preguntaActual.texto)
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.bottom)
                            .fixedSize(horizontal: false, vertical: true)
                        
                        ForEach(0..<preguntaActual.opciones.count, id: \.self) { index in
                            Button(action: {
                                seleccionarRespuesta(diccionarioPuntos: preguntaActual.puntosEmocion[index])
                            }) {
                                HStack {
                                    Text(preguntaActual.opciones[index])
                                        .multilineTextAlignment(.leading)
                                    Spacer()
                                }
                                .padding()
                                .frame(maxWidth: .infinity)
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.blue.opacity(0.5), lineWidth: 1)
                                )
                            }
                            .foregroundColor(.primary)
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle(cuestionarioTerminado ? "Resultado" : "Pregunta \(indicePregunta + 1) de \(preguntas.count)")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    func seleccionarRespuesta(diccionarioPuntos: [String: Int]) {
        for (emocion, puntos) in diccionarioPuntos {
            puntajes[emocion, default: 0] += puntos
        }
        
        if indicePregunta < preguntas.count - 1 {
            indicePregunta += 1
        } else {
            calcularResultado()
            cuestionarioTerminado = true
        }
    }
    
    // Función para determinar la emoción con más puntos
    func calcularResultado() {
        if let emocionGanadora = puntajes.max(by: { $0.value < $1.value })?.key {
            emocionResultado = emociones[emocionGanadora]
        }
    }
    
    func reiniciarCuestionario() {
        indicePregunta = 0
        puntajes = ["Alegria": 0, "Tristeza": 0, "Ira": 0, "Miedo": 0]
        cuestionarioTerminado = false
        emocionResultado = nil
    }
    
    func colorParaEmocion(_ nombreColor: String) -> Color {
        switch nombreColor {
        case "Amarillo": return .yellow
        case "Azul": return .blue
        case "Rojo": return .red
        case "Morado": return .purple
        default: return .gray
        }
    }
}

#Preview {
    ContentView()
}
