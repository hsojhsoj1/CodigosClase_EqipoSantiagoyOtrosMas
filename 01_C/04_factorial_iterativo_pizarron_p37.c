int factorial(int n) {
    if (n == 1 || n == 0) {
        return 1;
    }
    int i = n;
    int t1 = 1;
    while (i > 1) {
        t1 = t1 * i;
        i = i - 1;
    }
    return t1;
}
