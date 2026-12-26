-- In the PDF only: put each date in a left column beside its entry.
function Div(el)
  if FORMAT:match("typst") and el.classes:includes("row-date") then
    local out = { pandoc.RawBlock("typst", "#block(below: 0.75em, breakable: false)[#grid(columns: (3.1cm, 1fr), column-gutter: 0.4cm, [") }
    out[#out + 1] = pandoc.Plain(el.content[1].content)
    out[#out + 1] = pandoc.RawBlock("typst", "], [")
    for i = 2, #el.content do out[#out + 1] = pandoc.Plain(el.content[i].content) end
    out[#out + 1] = pandoc.RawBlock("typst", "])]")
    return out
  end
end
