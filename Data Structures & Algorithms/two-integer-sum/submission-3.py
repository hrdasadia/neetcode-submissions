class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        target_index = {}
        for i in range(len(nums)):
            val = target - nums[i]
            if val not in target_index.keys():
                target_index[val] = i
        res = []
        for i in range(len(nums)):
            if nums[i] in target_index.keys():
                if i != target_index[nums[i]]:
                    if i < target_index[nums[i]]:
                        res.append(i)
                        res.append(target_index[nums[i]])
                    else:
                        res.append(target_index[nums[i]])
                        res.append(i)
                    break
        return res