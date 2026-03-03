local filename = assert(arg[1], "Missing filename")

local model = "qwen3-vl:8b"
local prompt = "图片为一张桌游卡片。以矩形区域为单位提取每个元素的文本，这些文本中若夹杂图标，针对不同图标生成英文大写字母组成的标签，使用 [标签] 的形式插入文本的对应位置。请用 Markdown 格式输出结果：首先，以列表形式输出识别出来的文本。在每小节文本后用 (位置) 的格式给出元素的位置及颜色等信息；然后，用一句话简洁描述卡片中央区域的图片；最后，以列表形式列出所有的图标标签及对图标图形的描述，图标描述文字将用于之后识别处理类似卡片时统一图标缩写。请使用中文详尽描述"
local api_url = "http://localhost:11434/api/generate"
local cmd = 'curl -s -H "Content-Type: application/json" -X POST ' .. api_url .. " -d @-"
local payload_open = ('{"model":"%s","stream":false,"prompt":"%s","images":["'):format(model, prompt)
local payload_close = '"]}'

local function base64_decode(filename)
	local f = io.popen("base64 -w0 " .. filename)
	local result = f:read "*a"
	f:close()
	return result
end

local f = assert(io.popen(cmd, "w"))
f:write(payload_open)
f:write(base64_decode(filename))
f:write(payload_close)
f:close()
