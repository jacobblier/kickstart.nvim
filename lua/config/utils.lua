-- This is to check if ollama is available and, if so, run Ollama instead of Copilot.
local M = {}

function M.ollama_is_running()
  local handle = io.popen 'curl -s --max-time 1 http://localhost:11434 2>/dev/null'
  if not handle then
    return false
  end
  local result = handle:read '*a'
  handle:close()
  return result and result:find 'Ollama is running' ~= nil
end

return M
