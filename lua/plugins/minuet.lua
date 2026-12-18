---@type LazySpec
return {
  "milanglacier/minuet-ai.nvim",
  event = "User AstroFile",
  opts = {
    provider = "openai_fim_compatible",
    n_completions = 3,
    context_window = 8192,
    request_timeout = 5,
    provider_options = {
      openai_fim_compatible = {
        api_key = "TERM",
        name = "Ollama",
        end_point = "http://localhost:11434/v1/completions",
        model = "JetBrains/Mellum-4b-sft-all",
        stream = true,
        optional = {
          max_tokens = 96,
          top_p = 0.7,
        },
      },
    },
    virtualtext = {
      auto_trigger_ft = { "*" },
      auto_trigger_ignore_ft = {},
      keymap = {
        accept = "<A-f>",
        accept_line = "<A-w>",
        accept_n_lines = nil,
        -- Cycle to next completion item, or manually invoke completion
        next = "<A-a>",
        -- Cycle to prev completion item, or manually invoke completion
        prev = nil,
        dismiss = nil,
      },
      show_on_completion_menu = false,
    },
    throttle = 1000,
    debounce = 200,
  },
}
