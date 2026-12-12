import Foundation

struct Pregunta {
    let texto: String
    let opciones: [String]
    let puntosEmocion: [[String: Int]] 
}

struct Emocion {
    let nombre: String
    let descripcion: String
    let color: String
}

// Datos del cuestionario (5 preguntas)
let preguntas: [Pregunta] = [
    Pregunta(
        texto: "1. Es tu primer día en una nueva ciudad. ¿Qué haces?",
        opciones: ["A) Organizo un plan para conocer todo y hacer amigos", 
                   "B) Me quedo en casa recordando mi antiguo hogar", 
                   "C) Me frustro porque las cosas no salen como quiero", 
                   "D) Me da ansiedad pensar en todo lo que podría salir mal"],
        puntosEmocion: [["Alegria": 3], ["Tristeza": 3], ["Ira": 3], ["Miedo": 3]]
    ),
    Pregunta(
        texto: "2. Tus amigos te cancelan a última hora. ¿Cómo reaccionas?",
        opciones: ["A) Salgo a divertirme solo, ¡no pienso desaprovechar el día!", 
                   "B) Me siento desanimado y prefiero dormir", 
                   "C) Me enojo y les reclamo por su falta de compromiso", 
                   "D) Pienso que quizás ya no quieren ser mis amigos"],
        puntosEmocion: [["Alegria": 3], ["Tristeza": 3], ["Ira": 3], ["Miedo": 3]]
    ),
    Pregunta(
        texto: "3. ¿Cuál es tu reacción ante un examen difícil?",
        opciones: ["A) Confío en que me irá bien, me preparé", 
                   "B) Me pongo melancólico, extraño cuando era más fácil", 
                   "C) Me molesta que el profesor ponga cosas tan complicadas", 
                   "D) Siento un nudo en el estómago y quiero huir"],
        puntosEmocion: [["Alegria": 3], ["Tristeza": 3], ["Ira": 3], ["Miedo": 3]]
    ),
    Pregunta(
        texto: "4. Si pudieras cambiar algo de tu pasado, ¿qué sería?",
        opciones: ["A) Nada, todo lo que pasó me trajo cosas buenas", 
                   "B) Los momentos que no valoré lo suficiente", 
                   "C) Las veces que no defendí lo que pensaba", 
                   "D) Los errores que me hicieron pasar vergüenza"],
        puntosEmocion: [["Alegria": 3], ["Tristeza": 3], ["Ira": 3], ["Miedo": 3]]
    ),
    Pregunta(
        texto: "5. ¿Qué es lo que más valoras en la vida?",
        opciones: ["A) La felicidad y los buenos momentos", 
                   "B) La nostalgia y los recuerdos", 
                   "C) La justicia y la honestidad", 
                   "D) La seguridad y la protección"],
        puntosEmocion: [["Alegria": 3], ["Tristeza": 3], ["Ira": 3], ["Miedo": 3]]
    )
]

// Diccionario de emociones
let emociones: [String: Emocion] = [
    "Alegria": Emocion(nombre: "Alegría", descripcion: "Eres una persona optimista y llena de energía. Siempre buscas el lado positivo de las cosas y contagias tu felicidad a los demás.", color: "Amarillo"),
    "Tristeza": Emocion(nombre: "Tristeza", descripcion: "Eres una persona sensible y empática. Valoras los recuerdos y te tomas el tiempo para procesar tus emociones. A veces necesitas un abrazo.", color: "Azul"),
    "Ira": Emocion(nombre: "Ira", descripcion: "Eres una persona apasionada y con un fuerte sentido de la justicia. No toleras las injusticias y luchas por lo que crees correcto, aunque a veces te cueste controlar el enojo.", color: "Rojo"),
    "Miedo": Emocion(nombre: "Miedo", descripcion: "Eres una persona precavida y muy consciente de los riesgos. Te anticipas a los problemas para mantenerte a salvo, aunque a veces la ansiedad te juega malas pasadas.", color: "Morado")
]
