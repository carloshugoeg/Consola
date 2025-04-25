import random


def main():
    print("bienvenido a la consola de videojuegos interactiva")
    print("")
    print("primero jugaremos a adivina el numero")
    juego1()
    print("ahora jugaremos a adivina la palabra")
    juego2()
    print("gracias por jugar. el programa ha terminado.")


def juego1():
    print("\n--- adivina el numero ---")
    print("selecciona la dificultad:")
    print("1. facil (rango de 3 valores)")
    print("2. medio (rango de 7 valores)")
    print("3. dificil (rango de 15 valores)")

    try:
        nivel = input("elige una dificultad (1-3): ")

        if nivel == "1":
            minimo = 1
            maximo = 3
            oportunidades = 2
        elif nivel == "2":
            minimo = 1
            maximo = 7
            oportunidades = 3
        elif nivel == "3":
            minimo = 1
            maximo = 15
            oportunidades = 4
        else:
            print("opcion no valida, seleccionando modo facil por defecto")
            minimo = 1
            maximo = 3
            oportunidades = 2

        secreto = random.randint(minimo, maximo)

        print(f"estoy pensando en un numero entre {minimo} y {maximo}")
        print(f"tienes {oportunidades} intentos para adivinarlo")

        for i in range(oportunidades):
            try:
                respuesta = int(input("intento: " + str(i + 1)))

                if respuesta < minimo or respuesta > maximo:
                    print(f"el numero debe estar entre {minimo} y {maximo}")
                elif respuesta < secreto:
                    print("el numero es mayor")
                elif respuesta > secreto:
                    print("el numero es menor")
                else:
                    print("¡correcto! has adivinado el numero")
                    return
            except:
                print("error: debes ingresar un numero")

        print("se acabaron los intentos. el numero era" + str(secreto))
    except:
        print("ocurrio un error en el juego")


class Game2:
    def __init__(self):
        self.easy = [
            {"word": "perro", "hint": "animal domestico de cuatro patas que ladra"},
            {"word": "casa", "hint": "estructura donde viven las personas"},
            {"word": "sol", "hint": "estrella que ilumina nuestro planeta durante el dia"},
            {"word": "agua", "hint": "liquido vital para todos los seres vivos"},
            {"word": "libro", "hint": "objeto con paginas que contiene historias o informacion"},
            {"word": "arbol", "hint": "planta grande con tronco y ramas que da sombra"},
            {"word": "mesa", "hint": "mueble con una superficie plana y patas"}
        ]

        self.normal = [
            {"word": "guitarra", "hint": "instrumento musical de cuerdas"},
            {"word": "elefante", "hint": "animal grande con trompa"},
            {"word": "computadora", "hint": "dispositivo electronico para procesar datos"},
            {"word": "chocolate", "hint": "dulce hecho de cacao"},
            {"word": "bicicleta", "hint": "vehiculo de dos ruedas"},
            {"word": "telefono", "hint": "dispositivo para comunicarse a distancia"},
            {"word": "reloj", "hint": "muestra la hora"},
            {"word": "lapiz", "hint": "instrumento para escribir"}
        ]

        self.dificil = [
            {"word": "astronomia", "hint": "estudio de los astros"},
            {"word": "democracia", "hint": "sistema politico"},
            {"word": "fotosintesis", "hint": "proceso de las plantas"},
            {"word": "melancolía", "hint": "sentimiento de tristeza"},
            {"word": "diccionario", "hint": "libro de palabras"},
            {"word": "hipopotamo", "hint": "animal acuatico grande"},
            {"word": "telescopio", "hint": "instrumento optico"},
            {"word": "estetoscopio", "hint": "herramienta medica"},
            {"word": "biodiversidad", "hint": "variedad de vida"}
        ]

    def start(self):
        try:
            print("--- adivina la palabra ---")
            print("selecciona la dificultad:")
            print("1. facil (descripciones completas)")
            print("2. medio (algunas caracteristicas)")
            print("3. dificil (una sola pista)")

            nivel = input("elige una dificultad (1-3): ")

            if nivel == "1":
                lista = self.easy
                num = 7
            elif nivel == "2":
                lista = self.normal
                num = 8
            elif nivel == "3":
                lista = self.dificil
                num = 9
            else:
                print("opcion no valida, seleccionando modo facil por defecto")
                lista = self.easy
                num = 7

            if num > len(lista):
                num = len(lista)

            random.shuffle(lista)
            correctas = 0

            for i in range(num):
                actual = lista[i]
                print(f"palabra {i + 1}/{num}")
                print(f"pista: {actual['hint']}")

                try:
                    intento = input("tu respuesta: ").lower()

                    if intento == actual["word"]:
                        print("¡correcto!")
                        correctas += 1
                    else:
                        print("incorrecto. la palabra era: {actual['word']}")
                except:
                    print("ocurrio un error al procesar tu respuesta")

            print("juego terminado. acertaste {correctas} de {num} palabras")
        except:
            print("ocurrio un error en el juego")


def juego2():
    g = Game2()
    g.start()



try:
    main()
except Exception:
    print("ocurrio un error inesperado en el programa")