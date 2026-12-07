-- Write your query below
select left_operand, operator, right_operand, case 
when operator = '<' then var1.value<var2.value
when operator = '=' then var1.value=var2.value
when operator = '>' then var1.value>var2.value
end as value
from expressions left join variables var1 on expressions.left_operand = var1.name left join variables var2 on expressions.right_operand = var2.name