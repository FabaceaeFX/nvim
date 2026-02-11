-- Utility functions for Claude Code integration
local M = {}

-- Get the config directory
M.config_dir = vim.fn.stdpath("config")
M.claude_dir = M.config_dir .. "/.claude"
M.runbook_dir = M.config_dir .. "/docs/runbook"

-- Check if file exists
local function file_exists(path)
  local stat = vim.loop.fs_stat(path)
  return stat and stat.type == "file"
end

-- List all active Claude rules
function M.list_rules()
  local rules_dir = M.claude_dir .. "/rules"
  local handle = vim.loop.fs_scandir(rules_dir)

  if not handle then
    vim.notify("No Claude rules found", vim.log.levels.WARN)
    return {}
  end

  local rules = {}
  while true do
    local name, type = vim.loop.fs_scandir_next(handle)
    if not name then
      break
    end
    if type == "file" and name:match("%.md$") then
      table.insert(rules, name)
    end
  end

  return rules
end

-- Open a specific rule file
function M.open_rule(rule_name)
  local path = M.claude_dir .. "/rules/" .. rule_name
  if file_exists(path) then
    vim.cmd.edit(path)
  else
    vim.notify("Rule not found: " .. rule_name, vim.log.levels.ERROR)
  end
end

-- List all runbook entries
function M.list_runbooks()
  local handle = vim.loop.fs_scandir(M.runbook_dir)

  if not handle then
    vim.notify("No runbook directory found", vim.log.levels.WARN)
    return {}
  end

  local runbooks = {}
  while true do
    local name, type = vim.loop.fs_scandir_next(handle)
    if not name then
      break
    end
    if type == "file" and name:match("%.md$") and name ~= "_template.md" and name ~= "README.md" then
      table.insert(runbooks, name)
    end
  end

  return runbooks
end

-- Open a runbook entry
function M.open_runbook(runbook_name)
  local path = M.runbook_dir .. "/" .. runbook_name
  if file_exists(path) then
    vim.cmd.edit(path)
  else
    vim.notify("Runbook not found: " .. runbook_name, vim.log.levels.ERROR)
  end
end

-- Quick command to open runbook README
function M.open_runbook_index()
  local path = M.runbook_dir .. "/README.md"
  if file_exists(path) then
    vim.cmd.edit(path)
  else
    vim.notify("Runbook index not found", vim.log.levels.ERROR)
  end
end

-- Show info about Claude Code setup
function M.info()
  local rules = M.list_rules()
  local runbooks = M.list_runbooks()

  local info = {
    "Claude Code Configuration",
    "",
    "Rules (" .. #rules .. "):",
  }

  for _, rule in ipairs(rules) do
    table.insert(info, "  • " .. rule)
  end

  table.insert(info, "")
  table.insert(info, "Runbooks (" .. #runbooks .. "):")

  for _, runbook in ipairs(runbooks) do
    table.insert(info, "  • " .. runbook)
  end

  table.insert(info, "")
  table.insert(info, "Directories:")
  table.insert(info, "  Rules: " .. M.claude_dir .. "/rules")
  table.insert(info, "  Runbooks: " .. M.runbook_dir)

  vim.notify(table.concat(info, "\n"), vim.log.levels.INFO)
end

return M
