Algoritmo
    Definir numero, digito, i como entero
    Definir digitos como arreglos
    Definir contador como entero

    contador = 0
    Pedir un numero entero positivo
    Leer numero

    Mientras numero > 0 Hacer
        contador = contador + 1
        digitos[contador] = numero mod 10
        numero = Trunc(numero / 10)
    Fin mientras

    Para i = contador hasta 1 con paso -1
        Escribir digitos[i]
    Fin para
Fin Algoritmo
