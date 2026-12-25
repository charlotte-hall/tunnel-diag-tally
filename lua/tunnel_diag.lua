local M = {}
function M.tally(db_path, dry_run)
  local cmd = string.format("sqlite3 %q 'select severity, count(*) from diags group by severity'", db_path)
  if dry_run then return "dry-run: " .. cmd end
  local h = io.popen(cmd)
  local out = h and h:read("*a") or ""
  if h then h:close() end
  return out
end
return M