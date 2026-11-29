static int score_bits(unsigned int x) {
    int ans=0;
    while (x) { x &= x-1; ++ans; }
    return ans;
}
int calculateScore(int a, int b) {
    int x=score_bits(a), y=score_bits(b);
    return x >= y ? x*y : y/x;
}
