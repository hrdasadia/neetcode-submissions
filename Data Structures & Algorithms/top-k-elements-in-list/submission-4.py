class Solution:
    def topKFrequent(self, nums: List[int], k: int) -> List[int]:
        num_occ = {}
        for num in nums:
            if num in num_occ.keys():
                num_occ[num] += 1
            else:
                num_occ[num] = 1
        
        occ_num = {}
        for key, val in num_occ.items():
            if val in occ_num.keys():
                occ_num[val].append(key)
            else:
                occ_num[val] = [key]
        
        res = []
        for my_k in sorted(occ_num.keys(), reverse=True):
            if(len(res) >= k):
                    break
            for v in occ_num[my_k]:
                if(len(res) >= k):
                    break
                else:
                    res.append(v)
                
            
        return res
