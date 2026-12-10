-- 智能 ABC 式（参考 ibus 智能 ABC）临时英文

-- v 作为引导键；组合串保留真实大小写（"v English"），

-- e.g. v English -> English
--      ~~~~~~~~~    ~~~~~~~
--       输入值      输出值
--     (候选显示)

local v_en = {}

local PREFIX  = 'v'
local MAX_LEN = 48

-- Rime 修饰位掩码：Shift = 1, Lock = 2, Control = 4, Alt = 8
local function has_bit(mod, bit)
  return type(mod) == 'number' and math.floor(mod / bit) % 2 == 1
end

local function is_space_key(kc, repr)
  return kc == 0x20 or kc == 0xFF0D or kc == 0xFF8D
      or repr == 'space' or repr == 'Return' or repr == 'KP_Enter'
end

-- keycode 就是前端实际送来的字符（Shift+E 时已是 'E'）；
-- 取不到时退回 repr 的最后一段。
local function key_char(kc, repr)
  if type(kc) == 'number' and kc >= 0x21 and kc <= 0x7E then
    return string.char(kc)
  end
  local body = repr:match('([^+]+)$')
  if body and #body == 1 then return body end
end

function v_en.func(key, env)
  if key:release() then return 2 end

  local ctx   = env.engine.context
  local input = ctx.input
  if #input == 0 or input:sub(1, #PREFIX) ~= PREFIX then return 2 end

  local repr = key:repr()
  local kc   = key.keycode
  local mod  = key.modifier
  local ctrl, alt = has_bit(mod, 4), has_bit(mod, 8)

  -- 空格 / 回车：去掉开头的 v 和分隔空格后原样上屏
  if is_space_key(kc, repr) and not (ctrl or alt) then
    local text = input:sub(#PREFIX + 1):gsub('^%s+', '')
    if text == '' then text = PREFIX end
    ctx:clear()
    env.engine:commit_text(text)
    return 1
  end

  -- Ctrl / Alt 组合键放行给 key_binder 等
  if ctrl or alt then return 2 end

  local ch = key_char(kc, repr)
  if not ch then return 2 end
  local is_alpha = ch:match('^%a$')
  if not (is_alpha or ch:match('^%d$')) then return 2 end
  if #input >= MAX_LEN then return 1 end

  if is_alpha and (has_bit(mod, 1) or has_bit(mod, 2)) then ch = ch:upper() end
  if #input == #PREFIX then ch = ' ' .. ch end   -- v 与英文之间留一个空格
  ctx:push_input(ch)
  return 1
end

return v_en
