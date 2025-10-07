/*
Leetcode 594. Longest Harmonious Subsequence
*/

package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(find_LHS_01({1,3,2,2,5,2,3,7}))
    print(find_LHS_01({1,2,3,4}))
    print(find_LHS_01({1, 1, 1, 1}))
    print(find_LHS_01({1,3,5,7,9,11,13,15,17}))

    free_all(context.temp_allocator)

    // OUTPUT:
    // 5
    // 2
    // 0
    // 0
}

find_LHS_01 :: proc(nums: []int) -> int {
    c := Counter(nums)
    max_count := 0

    for val in c {
        if (val + 1) in c {
            max_count = max(max_count, c[val] + c[val + 1])
        }
    }
    return max_count
}

/*
PYTHON:
from collections import Counter

def findLHS(nums: list[int]) -> int:
    freq = Counter(nums)
    max_length = 0

    for num in freq:
        if num + 1 in freq:
            max_length = max(max_length, freq[num] + freq[num + 1])

    return max_length

*/
