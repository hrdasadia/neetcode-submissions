class Solution:
    def isAnagram(self, s: str, t: str) -> bool:
        if len(s) != len(t):
            return False

        seen = {}
        for char in s:
            if char in seen.keys():
                seen[char] += 1
            else:
                seen[char] = 1

        for char in t:
            if char not in seen.keys():
                return False
            else:
                if seen[char] == 1:
                    del seen[char]
                else:
                    seen[char] -= 1
        if seen == {}:
            return True
        return False
        