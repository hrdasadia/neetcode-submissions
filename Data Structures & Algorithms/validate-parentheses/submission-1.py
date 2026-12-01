class Solution:
    def isValid(self, s: str) -> bool:
        stack = []
        for char in s:
            print(stack)
            if char in ['(', '{', '[']:
                stack.append(char)
            else:
                if stack == []:
                    return False
                take = stack.pop()
                if char == ')' and take != '(':
                    return False
                elif char == ']' and take != '[':
                    return False
                elif char == '}' and take != '{':
                    return False
        if stack == []:
            return True
        return False
        