-- 接近于日语 IME 的右侧神秘搜索图标

-- 使用图标字体为 Segoe Fluent Icons
-- 有注释时显示为"注释 空格 图标"，没有注释时只显示图标。

-- 用 ShadowCandidate 包装候可以修改 comment，同时保留文本、质量和 preedit。
local search_icon = {}

-- local ICON = '\239\158\139'   -- U+F78B 搜索图标
local ICON = '\238\156\161'      -- U+E721

function search_icon.func(input, env)
  for cand in input:iter() do
    local comment = cand.comment or ''
    if   comment  == '' then comment = ICON
    else                     comment = comment .. ' ' .. ICON end
    yield(ShadowCandidate(cand, cand.type, cand.text, comment, true))
  end
end

return search_icon
