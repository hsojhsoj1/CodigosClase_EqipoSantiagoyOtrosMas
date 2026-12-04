#include <stdio.h>

int es_primo(int num) {
    if (num <= 1) return 0;
    for (int i = 2; i * i <= num; i++) {
        if (num % i == 0) return 0;
    }
    return 1;
}
int main() {
    int arreglo[] = {2, 8, 10, 11, 16, 21, 15};
    int n = sizeof(arreglo) /* REVISAR: falta ; y debe ser sizeof(arreglo)/sizeof(arreglo[0]) */

    printf("Numeros primos en el arreglo:\n");
    for (int i = 0; i < n; i++) {
        if (es_primo(arreglo[i])) {
            printf("%d es primo\n", arreglo[i]);
        } else {
            printf("%d no es primo\n", arreglo[i]);
        }
    }
    return 0;
}
