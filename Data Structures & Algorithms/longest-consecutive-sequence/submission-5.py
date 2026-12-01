class Solution:
    def longestConsecutive(self, nums: List[int]) -> int:
        if len(nums) == 0:
            return 0
        check = set()
        max_len = 1
        for num in nums:
            check.add(num)
        
        for num in nums:
            if num-1 in check:
                continue
            else:
                curr_max = 1
                for i in range(num+1, num+len(nums)):
                    if i in check:
                        curr_max += 1
                        if curr_max > max_len:
                            max_len = curr_max
                    else:
                        break

        
        return max_len

        