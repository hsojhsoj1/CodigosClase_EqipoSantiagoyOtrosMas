Inicio
    Escribir "introduce un número entero positivo"
    leer n
    si no es entero escribir "Error: caracter no valido"
    Si no
        mientras n > 1 hacer
            si n%2 == 0 entonces
                n = n/2
            Si no
                n = 3*n+1
            Fin si
            escribir n
        Fin mientras
    fin si
Fin
