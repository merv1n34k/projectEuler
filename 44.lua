local function pent(n)
    return n*(3*n-1)/2
end

local function is_pent(n)
    local val = (1 + math.sqrt(1 + 24 * n)) / 6
    return (math.tointeger(val) and true)
end

local function pmatrix(n,m)
    local mt = {} -- create the matrix
    for i=1,n do
        mt[i] = {}
        for j=1,m do
            local sum = pent(i) + pent(j)
            local diff = math.abs(pent(i) - pent(j))
            if is_pent(sum) and is_pent(diff) then
                mt[i][j] = diff
            end
        end
    end
    return mt
end

local mt = pmatrix(30000,30000)

for k,v in pairs(mt) do
    for k1,v1 in pairs(v) do
        print(k .. "," .. k1 .. ": " .. v1)
    end
end
