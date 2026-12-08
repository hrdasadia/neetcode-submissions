class Solution:
    def groupAnagrams(self, strs: List[str]) -> List[List[str]]:
        char_map = {
            'a': 2,
            'b': 3,
            'c': 5,
            'd': 7,
            'e': 11,
            'f': 13,
            'g': 17,
            'h': 19,
            'i': 23,
            'j': 29,
            'k': 31,
            'l': 37,
            'm': 41,
            'n': 43,
            'o': 47,
            'p': 53,
            'q': 59,
            'r': 61,
            's': 67,
            't': 71,
            'u': 73,
            'v': 79,
            'w': 83,
            'x': 89,
            'y': 97,
            'z': 101
        }
        res_dict = {}
        for st in strs:
            prod = 1
            for char in st:
                prod = prod * char_map[char]
            if prod not in res_dict.keys():
                res_dict[prod] = [st]
            else:
                res_dict[prod].append(st)
        res = []
        for r in res_dict.values():
            res.append(r)
        return res;