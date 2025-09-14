local rev = 0
for i=11,10^9 do
    local num_str = tostring(i)
    local rev_num_str = string.reverse(num_str)
    local sum = tonumber(num_str) + tonumber(rev_num_str)
    if string.match(sum,"[24680]") == nil and string.match(rev_num_str,"^0+") == nil then
        rev = rev + 1
    end
end
print(rev)
