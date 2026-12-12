import SwiftUI

struct ContentView: View {
    @State private var indicePregunta: Int = 0
    @State private var puntajeTotal: Int = 0
    @State private var cuestionarioTerminado: Bool = false
    @State private var personajeResultado: Personaje? = nil

    var body: some View {
        NavigationStack {
            VStack {
                if cuestionarioTerminado {
                    if let personaje = personajeResultado {
                        VStack(spacing: 20) {
                            Text("¡Tu personaje es!")
                                .font(.title)
                                .fontWeight(.bold)
                            
                            Text(personaje.nombre)
                                .font(.largeTitle)
                                .foregroundColor(.blue)
                                .fontWeight(.heavy)
                            
                            Text(personaje.descripcion)
                                .font(.body)
                                .multilineTextAlignment(.center)
                                .padding()
                            
                            Button("Volver a intentar") {
                                reiniciarCuestionario()
                            }
                            .buttonStyle(.borderedProminent)
                            .padding(.top)
                        }
                        .padding()
                    }
                } else {
                    let preguntaActual = preguntas[indicePregunta]
                    
                    VStack(alignment: .leading, spacing: 20) {
                        ProgressView(value: Double(indicePregunta + 1), total: Double(preguntas.count))
                            .padding(.bottom)
                        
                        Text(preguntaActual.texto)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .padding(.bottom)
                        
                        ForEach(0..<preguntaActual.opciones.count, id: \.self) { index in
                            Button(action: {
                                seleccionarRespuesta(puntaje: preguntaActual.puntajes[index])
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
    
    func seleccionarRespuesta(puntaje: Int) {
        puntajeTotal += puntaje
        
        if indicePregunta < preguntas.count - 1 {
            indicePregunta += 1
        } else {
            calcularResultado()
            cuestionarioTerminado = true
        }
    }
    
    // Función para determinar el personaje basado en el puntaje total
    func calcularResultado() {
        // Puntaje alto (12-15) -> Aventurero
        // Puntaje medio (8-11) -> Pensador
        // Puntaje bajo (5-7) -> Compañero
        if puntajeTotal >= 12 {
            personajeResultado = personajes["Aventurero"]
        } else if puntajeTotal >= 8 {
            personajeResultado = personajes["Pensador"]
        } else {
            personajeResultado = personajes["Compañero"]
        }
    }
    
    func reiniciarCuestionario() {
        indicePregunta = 0
        puntajeTotal = 0
        cuestionarioTerminado = false
        personajeResultado = nil
    }
}

#Preview {
    ContentView()
}
