local ls = require("luasnip")
local s, i, t = ls.snippet, ls.insert_node, ls.text_node
local fmt = require("luasnip.extras.fmt").fmt
local rep = require("luasnip.extras").rep

return {
  s("main", fmt([[
#include <stdio.h>

int main() {{
  {}
  return 0;
}}
]], {
    i(1, "// code here"),
  })),

  s("for", fmt("for (int {} = 0; {} < {}; {}++) {{\n  {}\n}}", {
    i(1, "i"),
    rep(1),
    i(2, "n"),
    rep(1),
    i(3),
  })),
}

