#include <stdio.h>

int main() {
    int n;
    /* REVISAR: falta declarar int fact = 1; */

    printf("Ingrese n: ");
    scanf("%d", &n);

    for (int i = 2; i <= n; i++)
        fact *= i;

    printf("%d", fact);
    return 0;
}
