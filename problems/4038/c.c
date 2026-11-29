int countSpecialIntegers(int* nums, int numsSize) {
    int counts[101] = {0}, ans = 0;
    for (int i=0; i<numsSize; ++i)
        if (!i || nums[i] != nums[i-1]) counts[nums[i]]++;
    for (int i=0; i<101; ++i) ans += counts[i] == 1;
    return ans;
}
