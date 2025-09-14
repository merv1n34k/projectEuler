-- Greatest common divisor
local M = {}

function M.gcd(a, b)
    while b ~= 0 do
        a, b = b, a % b
    end
    return a
end

local rad_num_cache = { [1] = 1 } -- n → numeric rad(n)

-- numeric radical (internal)
function M.rad(n)
    local r = rad_num_cache[n]
    if r then return r end -- memoised hit

    -- find smallest prime factor p of n
    local p = 2
    while p * p <= n and n % p ~= 0 do p = p + 1 end

    local res
    if p * p > n then -- n is prime
        res = n
    else              -- strip all p’s, recurse
        local m = n
        repeat m = math.floor(m / p) until m % p ~= 0
        res = p * M.rad(m)
    end
    rad_num_cache[n] = res -- memoise
    return res
end

--[=[function M.matrix(x, y, z)            -- 3-D sizes
  local data = {}                   -- flat storage (single table)
  local function idx(i, j, k)       -- 1-based indices
    return (i - 1) * y * z + (j - 1) * z + k
  end
  return function(i, j, k, v)       -- callable: get or set
    local p = idx(i, j, k)
    if v == nil then                -- read
      return data[p]
    else                            -- write
      data[p] = v
    end
  end
end --]=]

function M.abchit(n)
    local rad = {}
    for r = 1, n do rad[r] = M.rad(r) end
    local c = 0
    for k = 3, n do
        local half = (k - k % 2) / 2
        for i = 1, half do
            local j = k - i
            if rad[i] * rad[j] * rad[k] < k then
                if M.gcd(i, j) == 1 then
                    c = c + k
                end
            end
        end
    end
    return c
end

return M
