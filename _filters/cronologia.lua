-- En HTML, dentro de ::: {.cronologia}, quita la raya que sigue a la fecha
-- (la fecha va en su propia columna). En PDF la lista queda igual.
if not quarto.doc.is_format("html") then return {} end
return {{
  Div = function(div)
    if not div.classes:includes("cronologia") then return nil end
    return div:walk({
      Plain = function(p)
        local c = p.content
        if c[1] and c[1].t == "Strong" and c[2] and c[2].t == "Space"
           and c[3] and c[3].t == "Str" and c[3].text == "—" then
          c:remove(3); return pandoc.Plain(c)
        end
      end
    })
  end
}}
