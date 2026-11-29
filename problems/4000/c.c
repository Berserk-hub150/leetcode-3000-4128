int largestInteger(int n, int s) {
    if (s > 9 * n) return -1;
    int result = 0;
    while (n-- > 0) {
        int digit = s >= 9 ? 9 : s;
        result = 10 * result + digit;
        s -= digit;
    }
    return result;
}
