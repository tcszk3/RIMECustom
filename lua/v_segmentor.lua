-- v 模式下把整个组合串包成一个分段（挂在 abc_segmentor 之前）。

-- 此为修复预编辑显示成 "v E nglish"、大写后面的小写片段被当成拼音出中文候选的问题的实现。
local v_seg = {}

function v_seg.func(segmentation, env)
  local input = segmentation.input
  if input:sub(1, 1) ~= 'v' then return true end
  if segmentation:get_current_start_position() ~= 0 then return true end

  local seg = Segment(0, #input)
  -- tags 赋值在旧版 librime-lua 上可能不支持；失败也不影响效果
  pcall(function() seg.tags = { 'v_mode' } end)
  segmentation:add_segment(seg)
  return true
end

return v_seg
