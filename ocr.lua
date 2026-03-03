package.path = "?.lua;?/?.lua"
local json = require "json"
local lua = arg[-1]
local filename = assert(arg[1], "Missing filename")

local f = assert(io.popen(lua .. " request.lua " .. filename))
local result = f:read "*a"
f:close()
local t = json.decode(result)
local r1 = t.response
local r2 = r1:match "</think>\n*(.*)"
print(r2 or r1)
