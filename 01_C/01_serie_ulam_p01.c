#include <stdio.h>
int main() {
    int n;
    printf("Ingrese un número:");
    scanf("%d", &n);
    if (n <= 1) {
        printf("El número debe ser mayor a 1\n"); /* REVISAR: en el apunte falta el ) */
        return 1;
    }
    printf("%d", n);
    while (n > 1) {
        if (n % 2 == 0) {
            n = n / 2;
        } else {
            n = (n * 3) + 1;
        }
        printf("%d", n);
    }
    return 0;
}
