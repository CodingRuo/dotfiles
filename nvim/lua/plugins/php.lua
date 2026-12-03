-- PHP/Laravel: Pint statt php-cs-fixer, PHPStan/Larastan statt phpcs
return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters_by_ft.php = { "pint" } -- conform nimmt vendor/bin/pint, sonst Mason-pint
    end,
  },
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.php = { "phpstan" }
      opts.linters = opts.linters or {}
      opts.linters.phpstan = {
        -- nur in Projekten mit PHPStan-Konfiguration; nvim-lint nimmt selbst vendor/bin/phpstan, sonst global/Mason
        condition = function(ctx)
          return vim.fs.find({ "phpstan.neon", "phpstan.neon.dist", "phpstan.dist.neon" }, { path = ctx.dirname, upward = true })[1] ~= nil
        end,
      }
    end,
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "pint", "phpstan" })
    end,
  },
}
