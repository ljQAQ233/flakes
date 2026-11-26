local bchars = {
  prompt = {
    ' ',
    ' ',
    '─',
    '│',
    '│',
    ' ',
    '─',
    '└',
  },
  results = {
    '─',
    ' ',
    ' ',
    '│',
    '┌',
    '─',
    ' ',
    '│',
  },
  preview = {
    '─',
    '│',
    '─',
    '│',
    '┬',
    '┐',
    '┘',
    '┴',
  },
}

local bchars_full = {
  '─',
  '│',
  '─',
  '│',
  '┌',
  '┐',
  '┘',
  '└',
}

return {
  compact = bchars,
  full = bchars_full,
}
