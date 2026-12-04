#include <stdio.h>

int main() {
    // Declaramos un puntero de tipo FILE para manejar nuestro archivo
    FILE *archivo;

    // Usamos 'int' en vez de 'char' porque fgetc necesita poder guardar el EOF (que suele ser -1)
    int caracter;

    // Abrimos el archivo "datos.txt" en modo lectura ("r" de read)
    archivo = fopen("datos.txt", "r");

    // Revisamos si hubo algún error (por ejemplo, si el archivo no existe en la carpeta)
    if (archivo == NULL) {
        printf("Error: No se pudo abrir el archivo.\n");
        return 1; // Salimos del programa indicando que hubo una falla
    }

    // Leemos carácter por carácter. El ciclo se repite mientras no lleguemos al Fin de Archivo (EOF)
    while ((caracter = fgetc(archivo)) != EOF) {
        // Imprimimos el carácter que acabamos de leer en la pantalla
        putchar(caracter);
    }

    // Por buena práctica, cerramos el archivo al terminar para liberar los recursos del sistema
    fclose(archivo);

    return 0; // Todo salió bien
}
