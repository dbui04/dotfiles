vim.pack.add({
  "https://github.com/L3MON4D3/LuaSnip"
})

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmt = require("luasnip.extras.fmt").fmt

ls.add_snippets("typst", {
  -- Inline math: $...$
  -- m<Tab>
  s("m", {
    t("$"),
    i(1),
    t("$")
  }),

  -- Display math: $ ... $
  -- mm<Tab>
  s("mm", {
    t("$ "),
    i(1),
    t(" $")
  }),

  -- Sum
  -- sum<Tab>
  -- sum_(i=1)^(n) ...
  s(
    "sum",
    fmt("sum_({})^({}) {}", {
      i(1, "i=1"),
      i(2, "n"),
      i(3)
    })
  ),

  -- Product
  -- prod<Tab>
  -- product_(i=1)^(n) ...
  s(
    "prod",
    fmt("product_({})^({}) {}", {
      i(1, "i=1"),
      i(2, "n"),
      i(3)
    })
  ),

  -- Limit
  -- lim<Tab>
  -- lim_(x -> infinity) ...
  s(
    "lim",
    fmt("lim_({} -> {}) {}", {
      i(1, "x"),
      i(2, "infinity"),
      i(3)
    })
  ),

  -- Integral
  -- int<Tab>
  -- integral_(a)^(b) ... dif x
  s(
    "int",
    fmt("integral_({})^({}) {} dif {}", {
      i(1, "a"),
      i(2, "b"),
      i(3),
      i(4, "x")
    })
  )
})

-- Expand snippets / jump through snippet fields with Tab.
vim.keymap.set(
  { "i", "s" }, "<Tab>",
  function ()
    if ls.expand_or_locally_jumpable() then
      return "<Plug>luasnip-expand-or-jump"
    end

    return "<Tab>"
  end,
  {
    expr = true,
    silent = true
  }
)
