Algoritmo sin_titulo
    Definir str Como Cadena;
    Definir i, signo, num, digito Como Entero;

    Leer str
    i <- 1
    signo <- 1
    Si Subcadena(str, i, i) = "-" Entonces
        signo <- -1
        i <- i + 1
    FinSi
    num <- 0

    Para i <- i Hasta Longitud(str) Hacer
        digito <- ConvertirANumero(Subcadena(str, i, i))
        num <- num * 10 + digito
    FinPara

    // Aplicar el signo al número final
    num <- num * signo;
    Escribir "El número entero es: ", num

FinAlgoritmo
