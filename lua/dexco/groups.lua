local M = {}

local c = require("dexco.palette")

M.setup = function()
  return {
    -- Editor UI (Xcode 26 2 surfaces; drop `bg` on Normal/SignColumn to keep terminal transparency)
    Normal       = { fg = c.plain_text, bg = c.background },
    NormalFloat  = { fg = c.plain_text, bg = c.current_line_highlight },
    FloatBorder  = { fg = c.invisibles, bg = c.current_line_highlight },
    Cursor       = { fg = c.background, bg = c.insertion_point_color },
    CursorLine   = { bg = c.current_line_highlight },
    CursorLineNr = { fg = c.plain_text, bg = c.current_line_highlight, bold = true },
    LineNr       = { fg = c.invisibles },
    SignColumn   = { bg = c.background },
    Visual       = { bg = c.selected_text_background_color },
    NonText      = { fg = c.invisibles },
    Whitespace   = { fg = c.invisibles },
    WinSeparator = { fg = c.invisibles },
    Pmenu        = { fg = c.plain_text, bg = c.current_line_highlight },
    PmenuSel     = { fg = c.insertion_point_color, bg = c.selected_text_background_color },
    Search       = { fg = c.background, bg = c.number },
    IncSearch    = { fg = c.background, bg = c.preprocessor },

    -- Tree-sitter highlighting (https://neovim.io/doc/user/treesitter.html#_treesitter-syntax-highlighting)

    -- Identifiers
    ["@variable"] = { fg = c.plain_text }, -- various variable names
    ["@variable.builtin"] = { fg = c.keyword }, -- built-in variable names (e.g. this, self)
    ["@variable.parameter"] = { fg = c.member_declaration }, -- parameters of a function
    ["@variable.parameter.builtin"] = { fg = c.keyword }, -- special parameters (e.g. _, it)
    ["@variable.member"] = { fg = c.member_declaration }, -- object and struct fields

    ["@constant"] = { fg = c.project_member_constant }, -- constant identifiers
    ["@constant.builtin"] = { fg = c.keyword }, -- built-in constant values
    ["@constant.macro"] = { fg = c.preprocessor_macro }, -- constants defined by the preprocessor

    ["@module"] = { fg = c.plain_text }, -- modules or namespaces
    ["@module.builtin"] = { fg = c.plain_text }, -- built-in modules or namespaces
    ["@label"] = { fg = c.keyword }, -- GOTO and other labels (e.g. label: in C), including heredoc labels

    -- Literals
    ["@string"] = { fg = c.string }, -- string literals
    ["@string.documentation"] = { fg = c.markdown }, -- string documenting code (e.g. Python docstrings)
    ["@string.regexp"] = { fg = c.string_regex }, -- regular expressions
    ["@string.escape"] = { fg = c.number_character }, -- escape sequences
    ["@string.special"] = { fg = c.keyword_attribute }, -- other special strings (e.g. dates)
    ["@string.special.symbol"] = { fg = c.project_member_constant }, -- symbols or atoms
    ["@string.special.path"] = { fg = c.string }, -- filenames
    ["@string.special.url"] = { fg = c.link, underline = true }, -- URIs (e.g. hyperlinks)

    ["@character"] = { fg = c.number_character }, -- character literals
    ["@character.special"] = { fg = c.keyword_attribute }, -- special characters (e.g. wildcards)

    ["@boolean"] = { fg = c.keyword }, -- boolean literals
    ["@number"] = { fg = c.number }, -- numeric literals
    ["@number.float"] = { fg = c.number }, -- floating-point number literals

    -- Types
    ["@type"] = { fg = c.type_declaration }, -- type or class definitions and annotations
    ["@type.builtin"] = { fg = c.other_type_type }, -- built-in types
    ["@type.definition"] = { fg = c.type_declaration }, -- identifiers in type definitions (e.g. typedef <type> <identifier> in C)

    ["@attribute"] = { fg = c.keyword_attribute }, -- attribute annotations (e.g. @MainActor, Python decorators, Rust lifetimes)
    ["@attribute.builtin"] = { fg = c.keyword_attribute }, -- builtin annotations (e.g. @property in Python)
    ["@property"] = { fg = c.project_member_variable }, -- the key in key/value pairs

    -- Functions
    ["@function"] = { fg = c.member_declaration }, -- function definitions
    ["@function.builtin"] = { fg = c.other_member_function }, -- built-in functions
    ["@function.call"] = { fg = c.project_member_function }, -- function calls
    ["@function.macro"] = { fg = c.preprocessor_macro }, -- preprocessor macros

    ["@function.method"] = { fg = c.member_declaration }, -- method definitions
    ["@function.method.call"] = { fg = c.project_member_function }, -- method calls

    ["@constructor"] = { fg = c.project_type_class }, -- constructor calls and definitions
    ["@operator"] = { fg = c.plain_text }, -- symbolic operators (e.g. +, *)

    -- Keywords
    ["@keyword"] = { fg = c.keyword }, -- keywords not fitting into specific categories
    ["@keyword.coroutine"] = { fg = c.keyword }, -- keywords related to coroutines (e.g. go in Go, async/await in Python)
    ["@keyword.function"] = { fg = c.keyword }, -- keywords that define a function (e.g. func in Go, def in Python)
    ["@keyword.operator"] = { fg = c.keyword }, -- operators that are English words (e.g. and, or, as, is)
    ["@keyword.import"] = { fg = c.keyword }, -- keywords for including or exporting modules (e.g. import, from in Python)
    ["@keyword.type"] = { fg = c.keyword }, -- keywords describing namespaces and composite types (e.g. struct, enum)
    ["@keyword.modifier"] = { fg = c.keyword }, -- keywords modifying other constructs (e.g. const, static, public)
    ["@keyword.repeat"] = { fg = c.keyword }, -- keywords related to loops (e.g. for, while)
    ["@keyword.return"] = { fg = c.keyword }, -- keywords like return and yield
    ["@keyword.debug"] = { fg = c.preprocessor }, -- keywords related to debugging
    ["@keyword.exception"] = { fg = c.keyword }, -- keywords related to exceptions (e.g. throw, catch)

    ["@keyword.conditional"] = { fg = c.keyword }, -- keywords related to conditionals (e.g. if, else)
    ["@keyword.conditional.ternary"] = { fg = c.plain_text }, -- ternary operator (e.g. ?, :)

    ["@keyword.directive"] = { fg = c.preprocessor }, -- various preprocessor directives and shebangs
    ["@keyword.directive.define"] = { fg = c.preprocessor }, -- preprocessor definition directives

    -- Punctuation
    ["@punctuation.delimiter"] = { fg = c.plain_text }, -- delimiters (e.g. ;, ., ,)
    ["@punctuation.bracket"] = { fg = c.plain_text }, -- brackets (e.g. (), {}, [])
    ["@punctuation.special"] = { fg = c.plain_text }, -- special symbols (e.g. {} in string interpolation)

    -- Comments
    ["@comment"] = { fg = c.comment }, -- line and block comments
    ["@comment.documentation"] = { fg = c.markdown }, -- comments documenting code

    ["@comment.error"] = { fg = c.string, bold = true }, -- error-type comments (e.g. ERROR, FIXME, DEPRECATED)
    ["@comment.warning"] = { fg = c.preprocessor, bold = true }, -- warning-type comments (e.g. WARNING, FIX, HACK)
    ["@comment.todo"] = { fg = c.comment, bold = true }, -- todo-type comments (e.g. TODO, WIP)
    ["@comment.note"] = { fg = c.comment, bold = true }, -- note-type comments (e.g. NOTE, INFO, XXX)

    -- Markup
    ["@markup.strong"] = { bold = true }, -- bold text
    ["@markup.italic"] = { italic = true }, -- italic text
    ["@markup.strikethrough"] = { strikethrough = true }, -- struck-through text
    ["@markup.underline"] = { underline = true }, -- underlined text (only for literal underline markup!)

    ["@markup.heading"] = { fg = c.type_declaration, bold = true }, -- headings, titles (including markers)
    ["@markup.quote"] = { fg = c.markdown, italic = true }, -- block quotes
    ["@markup.math"] = { fg = c.number }, -- math environments (e.g. $ ... $ in LaTeX)

    ["@markup.link"] = { fg = c.link }, -- text references, footnotes, citations, etc.
    ["@markup.link.label"] = { fg = c.link }, -- link, reference descriptions
    ["@markup.link.url"] = { fg = c.link, underline = true }, -- URL-style links

    ["@markup.raw"] = { fg = c.link }, -- literal or verbatim text (e.g. inline code & Swift doc ``Symbol`` refs)
    ["@markup.raw.block"] = { fg = c.plain_text }, -- literal or verbatim text as a stand-alone block

    ["@markup.list"] = { fg = c.keyword }, -- list markers
    ["@markup.list.checked"] = { fg = c.project_member }, -- checked todo-style list markers
    ["@markup.list.unchecked"] = { fg = c.invisibles }, -- unchecked todo-style list markers

    -- Diffs
    ["@diff.plus"] = { fg = c.project_member }, -- added text (for diff files)
    ["@diff.minus"] = { fg = c.string }, -- deleted text (for diff files)
    ["@diff.delta"] = { fg = c.number }, -- changed text (for diff files)

    -- Tags
    ["@tag"] = { fg = c.project_type_class }, -- XML-style tag names (e.g. in XML, HTML, etc.)
    ["@tag.builtin"] = { fg = c.other_type_class }, -- builtin tag names (e.g. HTML5 tags)
    ["@tag.attribute"] = { fg = c.keyword_attribute }, -- XML-style tag attributes
    ["@tag.delimiter"] = { fg = c.comment }, -- XML-style tag delimiters

    -- LSP (https://neovim.io/doc/user/lsp.html#_lsp-highlight)
    ["@lsp.type.class"] = { fg = c.project_type_class }, -- Identifiers that declare or reference a class type
    ["@lsp.type.comment"] = {}, -- let Treesitter own comments, doc comments & TODO/NOTE tags
    ["@lsp.type.decorator"] = { fg = c.keyword_attribute }, -- Identifiers that declare or reference decorators and annotations
    ["@lsp.type.enum"] = { fg = c.project_type_class }, -- Identifiers that declare or reference an enumeration type
    ["@lsp.type.enumMember"] = { link = "@constant" }, -- Identifiers that declare or reference an enumeration property, constant, or member
    ["@lsp.type.event"] = { fg = c.project_member }, -- Identifiers that declare an event property
    ["@lsp.type.function"] = { link = "@function" }, -- Identifiers that declare a function
    ["@lsp.type.interface"] = { fg = c.project_type_type }, -- Identifiers that declare or reference an interface type
    ["@lsp.type.keyword"] = { link = "@keyword" }, -- Tokens that represent a language keyword
    ["@lsp.type.macro"] = { fg = c.preprocessor_macro }, -- Identifiers that declare a macro
    ["@lsp.type.method"] = { link = "@function.method" }, -- Identifiers that declare a member function or method
    ["@lsp.type.modifier"] = { link = "@keyword.modifier" }, -- Tokens that represent a modifier
    ["@lsp.type.namespace"] = { link = "@module" }, -- Identifiers that declare or reference a namespace, module, or package
    ["@lsp.type.number"] = { link = "@number" }, -- Tokens that represent a number literal
    ["@lsp.type.operator"] = { link = "@operator" }, -- Tokens that represent an operator
    ["@lsp.type.parameter"] = { link = "@variable.parameter" }, -- Identifiers that declare or reference a function or method parameters
    ["@lsp.type.property"] = { fg = c.project_member_variable }, -- Identifiers that declare or reference a member property, member field, or member variable
    ["@lsp.type.regexp"] = { fg = c.string_regex }, -- Tokens that represent a regular expression literal
    ["@lsp.type.string"] = { link = "@string" }, -- Tokens that represent a string literal
    ["@lsp.type.struct"] = { fg = c.project_type_class }, -- Identifiers that declare or reference a struct type
    ["@lsp.type.type"] = { fg = c.project_type_type }, -- Identifiers that declare or reference a type that is not covered above
    ["@lsp.type.typeParameter"] = { fg = c.project_type_type }, -- Identifiers that declare or reference a type parameter
    ["@lsp.type.variable"] = { link = "@variable" }, -- Identifiers that declare or reference a local or global variable

    ["@lsp.mod.deprecated"] = { strikethrough = true },

    ["@lsp.typemod.class.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.comment.documentation"] = { link = "@comment.documentation" },
    ["@lsp.typemod.enum.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.interface.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.macro.defaultLibrary"] = { fg = c.preprocessor_macro_system },
    ["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.property.defaultLibrary"] = { fg = c.other_member_variable },
    ["@lsp.typemod.struct.defaultLibrary"] = { link = "@type.builtin" },

    -- Rust LSP
    ["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },
    ["@lsp.type.builtinType"] = { link = "@type.builtin" },
    ["@lsp.type.lifetime"] = { fg = c.keyword_attribute },
    ["@lsp.typemod.static.declaration"] = { fg = c.member_declaration },
  }
end

return M
