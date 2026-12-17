return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  opts = {
    stiffness = 0.8,            -- higher = the head of the smear catches up faster
    trailing_stiffness = 0.5,   -- higher = shorter trail
    distance_stop_animating = 0.5,
  },
}
