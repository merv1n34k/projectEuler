local M = {}

-- generate triangle number
function M.gen_triang(n)
    local res = 0
    for i = 1, n do
        res = res + i
    end
    return res
end

-- slow, based on Sieve of Eratosthenes
function M.factors(n)
    local skip = {}
    local p = 1
    local count = 1
    local step = n % 2 == 0 and 1 or 2
    while p < math.sqrt(n) do
        if not skip[p] then
            local i = p
            while i < n do
                if n % i == 0 then
                    count = count + 1
                end
                skip[i] = true
                i = i + p
            end
        end
        p = p + step
    end
    return count
end

-- fast approach
function M.fac2(n)
    local count = 0
    local step = n % 2 == 0 and 1 or 2
    for i = 1, math.floor(math.sqrt(n)), step do
        if n % i == 0 then
            count = count + 1
            if i ~= n / i then
                count = count + 1
            end
        end
    end
    return count
end

function M.answer(n)
    local m = 0
    local i = 1
    local nt = 0
    repeat
        nt = M.gen_triang(i)
        m = M.fac2(nt)
        i = i + 1
    until m > n
    return nt
end

return M
