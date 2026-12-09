-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
  -- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
  -- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
  -- for security reasons
  ecosystem = {
    enforce_permissions = true,
  },

  -- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
  general = {
    gaps_in          = 2,
    gaps_out         = 5,

    border_size      = 2,

    col              = {
      active_border   = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },

    -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
    resize_on_border = false,

    -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
    allow_tearing    = false,

    layout           = "hy3",
  },

  --- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
  decoration = {
    rounding         = 10,
    rounding_power   = 2,

    -- Change transparency of focused and unfocused windows
    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    shadow           = {
      enabled      = true,
      range        = 4,
      render_power = 3,
      color        = 0xee1a1a1a,
    },

    blur             = {
      enabled  = true,
      size     = 3,
      passes   = 1,
      vibrancy = 0.1696,
    },
  },

  --- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/#animations
  animations = {
    enabled = true,
  },

  --- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/#misc
  misc = {
    force_default_wallpaper  = 0,
    disable_hyprland_logo    = true,
    disable_splash_rendering = true,
  },
})
