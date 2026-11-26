local M = {}

---Session chosen in the picker, per working directory.
---@type table<string, string> cwd -> session id
local selected = {}

local installed = false

---@param session opencode.server.Session
---@return boolean
local function is_live(session)
  return not (session.time and session.time.archived)
end

---@return string?
local function current_id()
  return selected[vim.fn.getcwd()]
end

---Session id picked for the current directory, if any.
---@return string?
function M.get()
  return current_id()
end

---Route prompts to the session picked with `select()`.
---
---Falls back to opencode.nvim's own resolution (most recently updated session
---for the current directory) when nothing is picked or the picked session is
---gone.
function M.setup()
  if installed then
    return
  end
  installed = true

  local Server = require('opencode.server')
  local Promise = require('opencode.promise')
  local resolve_session = Server.resolve_session

  function Server:resolve_session()
    local chosen = current_id()
    if not chosen then
      return resolve_session(self)
    end
    return self:get_sessions():next(function(sessions)
      for _, session in ipairs(sessions) do
        if session.id == chosen and is_live(session) then
          return Promise.resolve(session)
        end
      end
      selected[vim.fn.getcwd()] = nil
      return resolve_session(self)
    end)
  end
end

---@param sessions opencode.server.Session[]
local function open_picker(sessions)
  local pickers = require('telescope.pickers')
  local finders = require('telescope.finders')
  local sorters = require('telescope.sorters')
  local actions = require('telescope.actions')
  local action_state = require('telescope.actions.state')

  local cwd = vim.fn.getcwd()
  local chosen = current_id()

  ---@param session opencode.server.Session
  local function entry_maker(session)
    local updated = ''
    if session.time and session.time.updated then
      updated = os.date('%m-%d %H:%M', session.time.updated / 1000)
    end
    return {
      value = session,
      display = ('%s %s  %s'):format(
        session.id == chosen and '●' or ' ',
        updated,
        session.title or session.id
      ),
      ordinal = (session.title or '') .. ' ' .. session.id,
    }
  end

  pickers
    .new({}, {
      prompt_title = 'opencode sessions',
      sorting_strategy = 'ascending',
      finder = finders.new_table({
        results = sessions,
        entry_maker = entry_maker,
      }),
      border = true,
      borderchars = require('mylib.border').full,
      sorter = sorters.get_substr_matcher(),
      attach_mappings = function(prompt_bufnr)
        actions.select_default:replace(function()
          local entry = action_state.get_selected_entry()
          actions.close(prompt_bufnr)
          if entry and entry.value then
            selected[cwd] = entry.value.id
            vim.notify(
              'opencode -> ' .. (entry.value.title or entry.value.id)
            )
          end
        end)
        return true
      end,
    })
    :find()
end

---Pick the session that subsequent prompts are sent to.
function M.select()
  require('opencode.server.discovery')
    .get()
    :next(function(server)
      return server:get_sessions():next(function(sessions)
        sessions = vim.tbl_filter(is_live, sessions)
        if #sessions == 0 then
          vim.notify(
            'No opencode sessions for ' .. vim.fn.getcwd(),
            vim.log.levels.WARN
          )
          return
        end
        open_picker(sessions)
      end)
    end)
    :catch(function(err)
      vim.notify(tostring(err), vim.log.levels.ERROR)
    end)
end

return M
