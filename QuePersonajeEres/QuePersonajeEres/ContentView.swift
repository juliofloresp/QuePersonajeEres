import SwiftUI

struct ContentView: View {
    // Estado para controlar el índice de la pregunta actual
    @State private var indicePregunta: Int = 0
    // Estado para acumular el puntaje total
    @State private var puntajeTotal: Int = 0
    // Estado para saber si el cuestionario ha terminado
    @State private var cuestionarioTerminado: Bool = false
    // Estado para guardar el personaje resultante
    @State private var personajeResultado: Personaje? = nil

    var body: some View {
        NavigationStack {
            VStack {
                if cuestionarioTerminado {
                    // Vista de Resultado Final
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
                    // Vista del Cuestionario
                    let preguntaActual = preguntas[indicePregunta]
                    
                    VStack(alignment: .leading, spacing: 20) {
                        // Barra de progreso
                        ProgressView(value: Double(indicePregunta + 1), total: Double(preguntas.count))
                            .padding(.bottom)
                        
                        Text(preguntaActual.texto)
                            .font(.title2)
                            .fontWeight(.semibold)
                            .padding(.bottom)
                        
                        // Lista de opciones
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
    
    // Función que se ejecuta al seleccionar una respuesta
    func seleccionarRespuesta(puntaje: Int) {
        // Acumulamos el puntaje
        puntajeTotal += puntaje
        
        // Avanzamos a la siguiente pregunta
        if indicePregunta < preguntas.count - 1 {
            indicePregunta += 1
        } else {
            // Si era la última pregunta, calculamos el resultado
            calcularResultado()
            cuestionarioTerminado = true
        }
    }
    
    // Función para determinar el personaje basado en el puntaje total
    func calcularResultado() {
        // Lógica simple de puntaje:
        // Puntaje alto (12-15) -> Aventurero
        // Puntaje medio (8-11) -> Pensador
        // Puntaje bajo (5-7) -> Compañero
        // (Los rangos pueden ajustarse según la cantidad de preguntas y opciones)
        if puntajeTotal >= 12 {
            personajeResultado = personajes["Aventurero"]
        } else if puntajeTotal >= 8 {
            personajeResultado = personajes["Pensador"]
        } else {
            personajeResultado = personajes["Compañero"]
        }
    }
    
    // Función para reiniciar el cuestionario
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
