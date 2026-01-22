-- git-dates.lua
-- Filtro para agregar fechas de Git a los metadatos del documento

local function exec(cmd)
  local handle = io.popen(cmd)
  if handle then
    local result = handle:read("*a")
    handle:close()
    return result:gsub("^%s+", ""):gsub("%s+$", "")
  end
  return nil
end

local function get_git_dates(file_path)
  if not file_path then
    return nil, nil
  end

  -- Fecha de creación (primer commit)
  -- Usar --reverse para obtener el commit más antiguo primero, compatible con Windows
  local created_cmd = string.format(
    'git log --follow --format="%%ai" --diff-filter=A --reverse -1 -- "%s" 2>nul',
    file_path:gsub("\\", "/")
  )
  local created = exec(created_cmd)

  -- Fecha de última modificación
  local modified_cmd = string.format(
    'git log -1 --format="%%ai" -- "%s" 2>nul',
    file_path:gsub("\\", "/")
  )
  local modified = exec(modified_cmd)

  -- Formatear las fechas (solo fecha, sin hora)
  if created and created ~= "" then
    created = created:match("(%d%d%d%d%-%d%d%-%d%d)")
  end

  if modified and modified ~= "" then
    modified = modified:match("(%d%d%d%d%-%d%d%-%d%d)")
  end

  return created, modified
end

function Meta(meta)
  -- Solo procesar si estamos en una página HTML
  if quarto.doc.is_format("html") then
    -- Obtener el path del archivo actual
    local input_file = quarto.doc.input_file

    if input_file then
      local created, modified = get_git_dates(input_file)

      -- Crear la tabla git-dates si no existe
      if not meta['git-dates'] then
        meta['git-dates'] = {}
      end

      -- Solo agregar si no están ya definidos en el YAML
      if created and not meta['git-dates'].created then
        meta['git-dates'].created = pandoc.MetaString(created)
      end

      if modified and not meta['git-dates'].modified then
        meta['git-dates'].modified = pandoc.MetaString(modified)
      end

      -- Agregar el source file para los enlaces de edición
      -- Normalizar el path para usar forward slashes
      local normalized_path = input_file:gsub("\\", "/")

      -- Extraer solo el path relativo (después de la última carpeta "diario-viaje-kelly-colombia/")
      local relative_path = normalized_path:match(".*/diario%-viaje%-kelly%-colombia/(.+)$")
      if not relative_path then
        relative_path = normalized_path:match("([^/]+/[^/]+%.qmd)$") or normalized_path
      end

      meta['source-file'] = pandoc.MetaString(relative_path)

      -- Agregar un script con los datos para el JavaScript del TOC
      if not meta['header-includes'] then
        meta['header-includes'] = pandoc.MetaList{}
      end

      -- Construir el objeto JSON con los datos de la página
      local json_data = "{}"
      local data_parts = {}

      -- Convertir authors-ipa si existe
      if meta['authors-ipa'] then
        local authors_list = meta['authors-ipa']
        if type(authors_list) == "table" and #authors_list > 0 then
          local authors = {}
          for _, author in ipairs(authors_list) do
            table.insert(authors, '"' .. pandoc.utils.stringify(author):gsub('"', '\\"') .. '"')
          end
          local authors_json = "[" .. table.concat(authors, ",") .. "]"
          table.insert(data_parts, 'authors:' .. authors_json)
        end
      end

      -- Convertir contributors si existe
      if meta.contributors then
        local contrib_list = meta.contributors
        if type(contrib_list) == "table" and #contrib_list > 0 then
          local contribs = {}
          for _, contrib in ipairs(contrib_list) do
            table.insert(contribs, '"' .. pandoc.utils.stringify(contrib):gsub('"', '\\"') .. '"')
          end
          local contrib_json = "[" .. table.concat(contribs, ",") .. "]"
          table.insert(data_parts, 'contributors:' .. contrib_json)
        end
      end

      if modified then
        table.insert(data_parts, 'lastModified:"' .. modified .. '"')
      end

      if meta.license then
        local license_text = pandoc.utils.stringify(meta.license.text or "")
        local license_url = pandoc.utils.stringify(meta.license.url or "")
        table.insert(data_parts, 'license:{text:"' .. license_text:gsub('"', '\\"') .. '",url:"' .. license_url:gsub('"', '\\"') .. '"}')
      end

      json_data = "{" .. table.concat(data_parts, ",") .. "}"

      -- Agregar el script al header
      local script = pandoc.RawBlock('html', '<script>window.quartoPageData=' .. json_data .. ';</script>')
      table.insert(meta['header-includes'], script)
    end
  end

  return meta
end
