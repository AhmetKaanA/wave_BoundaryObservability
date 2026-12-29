function text = bold(text)
% Bold LaTeX for a text that can contain formulas. An empty text stays empty.

if text ~= ""
    text = "\textbf{\boldmath " + text + "}";
end
end
