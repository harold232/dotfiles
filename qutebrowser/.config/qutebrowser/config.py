# ==============================================================================
# Qutebrowser - Configuración Minimalista (Space Gray & Pastel Zen)
# Sincronizado con Ghostty, Neovim y Starship
# ==============================================================================

# No cargar configuración autogenerada de la GUI para mantener el archivo limpio
config.load_autoconfig(False)

# ------------------------------------------------------------------------------
# 1. Paleta de Colores (Space Gray + Pastel Zen)
# ------------------------------------------------------------------------------
bg0       = '#1c1c1e'  # Fondo principal Space Gray
bg1       = '#2c2c2e'  # Superficie elevada (pestañas inactivas, menús)
bg2       = '#363a4f'  # Selección y elementos destacados
fg0       = '#ffffff'  # Blanco puro para texto activo
fg1       = '#dcdbe6'  # Texto base descansado
fg_muted  = '#7b7891'  # Texto atenuado / secundario

pink      = '#f2b8c6'  # Rosa empolvado (errores, HTTP inseguro)
mint      = '#b8e0d2'  # Verde menta (HTTPS seguro, descargas completas)
yellow    = '#ead6a8'  # Vainilla pastel (búsquedas, advertencias)
blue      = '#b6d0e2'  # Azul hielo (pestaña activa, enlaces)
purple    = '#cbb8e6'  # Lavanda (modo caret, URLs especiales)
cyan      = '#a8d5e5'  # Cian pastel (hints y atajos)

# ------------------------------------------------------------------------------
# 2. Barra de Estado (Statusbar)
# ------------------------------------------------------------------------------
c.statusbar.padding = {'top': 5, 'bottom': 5, 'left': 10, 'right': 10}
c.statusbar.position = 'bottom'

# Modo Normal
c.colors.statusbar.normal.bg = bg0
c.colors.statusbar.normal.fg = fg1

# Modo Comando (:open, :set, etc.)
c.colors.statusbar.command.bg = bg0
c.colors.statusbar.command.fg = fg0

# Modo Inserción (al escribir en cajas de texto)
c.colors.statusbar.insert.bg = mint
c.colors.statusbar.insert.fg = bg0

# Modo Caret (selección de texto con teclado tipo Vim)
c.colors.statusbar.caret.bg = purple
c.colors.statusbar.caret.fg = bg0
c.colors.statusbar.caret.selection.bg = blue
c.colors.statusbar.caret.selection.fg = bg0

# Progreso y URLs
c.colors.statusbar.progress.bg = blue
c.colors.statusbar.url.fg = fg1
c.colors.statusbar.url.hover.fg = blue
c.colors.statusbar.url.success.http.fg = yellow
c.colors.statusbar.url.success.https.fg = mint
c.colors.statusbar.url.warn.fg = pink
c.colors.statusbar.url.error.fg = pink

# ------------------------------------------------------------------------------
# 3. Pestañas (Tabs)
# ------------------------------------------------------------------------------
c.tabs.position = 'top'
c.tabs.padding = {'top': 5, 'bottom': 5, 'left': 10, 'right': 10}
c.tabs.indicator.width = 2
c.tabs.title.format = '{index}: {audio}{current_title}'

# Barra de pestañas
c.colors.tabs.bar.bg = bg0

# Pestañas Inactivas (Superficie suave y texto discreto)
c.colors.tabs.even.bg = bg1
c.colors.tabs.odd.bg = bg1
c.colors.tabs.even.fg = fg_muted
c.colors.tabs.odd.fg = fg_muted

# Pestaña Activa (Fondo Space Gray integrado con el texto en Azul Hielo)
c.colors.tabs.selected.even.bg = bg0
c.colors.tabs.selected.odd.bg = bg0
c.colors.tabs.selected.even.fg = blue
c.colors.tabs.selected.odd.fg = blue

# Indicadores de estado de pestañas
c.colors.tabs.indicator.start = blue
c.colors.tabs.indicator.stop = mint
c.colors.tabs.indicator.error = pink

# ------------------------------------------------------------------------------
# 4. Menú de Autocompletado (Completion Widget)
# ------------------------------------------------------------------------------
c.completion.shrink = True
c.completion.scrollbar.width = 8

# Categorías
c.colors.completion.category.bg = bg0
c.colors.completion.category.fg = blue
c.colors.completion.category.border.top = bg0
c.colors.completion.category.border.bottom = bg1

# Elementos
c.colors.completion.even.bg = bg0
c.colors.completion.odd.bg = bg1
c.colors.completion.fg = fg1

# Elemento seleccionado
c.colors.completion.item.selected.bg = bg2
c.colors.completion.item.selected.fg = fg0
c.colors.completion.item.selected.border.top = bg2
c.colors.completion.item.selected.border.bottom = bg2

# Coincidencia de búsqueda y scrollbar
c.colors.completion.match.fg = mint
c.colors.completion.scrollbar.bg = bg0
c.colors.completion.scrollbar.fg = fg_muted

# ------------------------------------------------------------------------------
# 5. Hints (Pulsar 'f' para hacer clic en enlaces con el teclado)
# ------------------------------------------------------------------------------
c.hints.border = f'1px solid {bg0}'
c.hints.radius = 4
c.hints.padding = {'top': 1, 'bottom': 1, 'left': 4, 'right': 4}

c.colors.hints.bg = yellow
c.colors.hints.fg = bg0
c.colors.hints.match.fg = pink

# ------------------------------------------------------------------------------
# 6. Mensajes y Descargas
# ------------------------------------------------------------------------------
# Mensajes emergentes
c.colors.messages.info.bg = bg1
c.colors.messages.info.fg = fg0
c.colors.messages.warning.bg = yellow
c.colors.messages.warning.fg = bg0
c.colors.messages.error.bg = pink
c.colors.messages.error.fg = bg0

# Barra de descargas
c.colors.downloads.bar.bg = bg0
c.colors.downloads.start.bg = blue
c.colors.downloads.start.fg = bg0
c.colors.downloads.stop.bg = mint
c.colors.downloads.stop.fg = bg0
c.colors.downloads.error.bg = pink
c.colors.downloads.error.fg = bg0

# ------------------------------------------------------------------------------
# 7. Páginas Web y Modo Oscuro Forzado
# ------------------------------------------------------------------------------
# Fuerza a los sitios web a renderizarse con fondo oscuro que combine con la terminal
c.colors.webpage.preferred_color_scheme = 'dark'
c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.policy.images = 'never'
c.colors.webpage.bg = bg0

# ------------------------------------------------------------------------------
# 8. Tipografía (JetBrainsMono Nerd Font)
# ------------------------------------------------------------------------------
font_mono = 'JetBrainsMono Nerd Font'
c.fonts.default_family = [font_mono, 'monospace']
c.fonts.default_size = '10pt'

c.fonts.tabs.selected = f'10pt {font_mono}'
c.fonts.tabs.unselected = f'10pt {font_mono}'
c.fonts.statusbar = f'10pt {font_mono}'
c.fonts.downloads = f'10pt {font_mono}'
c.fonts.hints = f'bold 9pt {font_mono}'
c.fonts.completion.entry = f'10pt {font_mono}'
c.fonts.completion.category = f'bold 10pt {font_mono}'

# ------------------------------------------------------------------------------
# 9. Navegación, Búsqueda y Páginas de Inicio
# ------------------------------------------------------------------------------
c.url.start_pages = ['https://duckduckgo.com']
c.url.default_page = 'https://duckduckgo.com'

c.url.searchengines = {
    'DEFAULT': 'https://duckduckgo.com/?q={}',
    'g':       'https://google.com/search?q={}',
    'gh':      'https://github.com/search?q={}',
    'yt':      'https://youtube.com/results?search_query={}',
}

# Deshabilitar barra de scroll para estética ultra-limpia
c.scrolling.bar = 'never'

# Zoom por defecto al 75%
c.zoom.default = '75%'

# ------------------------------------------------------------------------------
# 10. Bloqueo de Publicidad y Rastreo (Adblock)
# ------------------------------------------------------------------------------
c.content.blocking.enabled = True
c.content.blocking.method = 'auto'
c.content.blocking.hosts.lists = [
    'https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts',
]

