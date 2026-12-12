# QuePersonajeEres

import Foundation

// Estructura para una pregunta del cuestionario
struct Pregunta {
    let texto: String
    let opciones: [String]
    let puntajes: [Int] // El puntaje que suma cada opción
}

// Estructura para el resultado final (personaje)
struct Personaje {
    let nombre: String
    let descripcion: String
}

// Datos del cuestionario (5 preguntas)
// Cada pregunta tiene 3 opciones que suman puntos a un arquetipo diferente.
// Imaginemos 3 personajes: Aventurero (puntos altos), Pensador (puntos medios), Compañero (puntos bajos).
let preguntas: [Pregunta] = [
    Pregunta(
        texto: "1. ¿Qué prefieres hacer en tu tiempo libre?",
        opciones: ["A) Entrenar y mejorar mis habilidades", "B) Investigar y resolver misterios", "C) Descansar y disfrutar la vida"],
        puntajes: [3, 2, 1]
    ),
    Pregunta(
        texto: "2. ¿Cuál es tu mayor virtud?",
        opciones: ["A) La valentía", "B) La inteligencia", "C) La lealtad"],
        puntajes: [3, 2, 1]
    ),
    Pregunta(
        texto: "3. ¿Cómo enfrentas los problemas?",
        opciones: ["A) De frente y con fuerza", "B) Analizando todas las opciones", "C) Con ayuda de mis amigos"],
        puntajes: [3, 2, 1]
    ),
    Pregunta(
        texto: "4. ¿Qué elemento te representa más?",
        opciones: ["A) Fuego", "B) Tecnología", "C) Naturaleza"],
        puntajes: [3, 2, 1]
    ),
    Pregunta(
        texto: "5. ¿Cuál es tu objetivo principal?",
        opciones: ["A) Ser el mejor en lo que hago", "B) Descubrir la verdad", "C) Proteger a los míos"],
        puntajes: [3, 2, 1]
    )
]

// Diccionario de personajes con sus descripciones
let personajes: [String: Personaje] = [
    "Aventurero": Personaje(nombre: "El Aventurero", descripcion: "Eres valiente, decidido y siempre buscas superar tus límites. No temes al peligro y vives la vida al máximo."),
    "Pensador": Personaje(nombre: "El Pensador", descripcion: "Eres analítico, observador y resuelves cualquier problema con lógica. Prefieres la estrategia antes que la fuerza bruta."),
    "Compañero": Personaje(nombre: "El Compañero Leal", descripcion: "Valoras la amistad por encima de todo. Eres el apoyo incondicional de tus seres queridos y siempre estás ahí para ellos.")
]
