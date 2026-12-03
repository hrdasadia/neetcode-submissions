class Solution:
    def trap(self, height: List[int]) -> int:
        right_max = len(height) * [0]

        max_so_far = 0
        for i in range(len(height)-1, -1, -1):
            if height[i] > max_so_far:
                max_so_far = height[i]
            right_max[i] = max_so_far
        #print(right_max)

        water = 0

        left_max_so_far = height[0]
        for i in range(1, len(height)-1):
            
            curr_water = min(left_max_so_far, right_max[i]) - height[i]
            #print(i, left_max_so_far, right_max[i], curr_water) 
            if height[i] > left_max_so_far:
                left_max_so_far = height[i]
            if curr_water > 0:
                water += curr_water
        
        return water