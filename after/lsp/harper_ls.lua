return {
  settings = {
    ["harper-ls"] = {
      diagnosticSeverity = "hint",
      isolateEnglish = true,
      dialect = "British",
      linters = {
        MissingIndefiniteArticle = true,
        PreferPled = true,
        AvoidContractions = true,
        SpelledNumbers = true,
        BoringWords = true,
        PreferSnuck = true,
        MoreAdjective = true,
      },
    },
  },
}
