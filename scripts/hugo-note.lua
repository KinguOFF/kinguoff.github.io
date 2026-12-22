-- Keep equations in the delimiters configured in hugo.toml.
function Math(math)
  if math.mathtype == "DisplayMath" then
    local equation = math.text:match("^%s*(.-)%s*$")
    return pandoc.RawInline("markdown", "\n\n$$\n" .. equation .. "\n$$\n\n")
  end
  return pandoc.RawInline("markdown", "\\(" .. math.text .. "\\)")
end

function Meta(meta)
  meta.date = meta.date or pandoc.MetaString(os.date("%Y-%m-%d"))
  if not meta.title then
    local filename = PANDOC_STATE.input_files[1]:match("([^/]+)$")
    local title = filename:gsub("%.tex$", ""):gsub("[-_]", " ")
    meta.title = pandoc.MetaString(title)
  end
  return meta
end
