return {
  {
    prefix = "m",
    body = [[\$$1\$]],
    desc = "Inline math"
  },

  {
    prefix = "mm",
    body = [[\$ $1 \$]],
    desc = "Display math"
  },

  {
    prefix = "sum",
    body = [[sum_(${1:i=1})^(${2:n}) $3]],
    desc = "Sum"
  },

  {
    prefix = "prod",
    body = [[product_(${1:i=1})^(${2:n}) $3]],
    desc = "Product"
  },

  {
    prefix = "lim",
    body = [[lim_(${1:x} -> ${2:infinity}) $3]],
    desc = "Limit"
  },

  {
    prefix = "int",
    body = [[integral_(${1:a})^(${2:b}) $3 dif ${4:x}]],
    desc = "Integral"
  }
}
