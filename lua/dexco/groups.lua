local M = {}

local c = require("dexco.palette")

M.setup = function()
  return {
    -- Tree-sitter highlighting (https://neovim.io/doc/user/treesitter.html#_treesitter-syntax-highlighting)
    -- TODO: #00ff00 Is the sentinel for incomplete bindings - it's flagrantly obvious when it shows up, but is still readable in dark mode (so I can keep working)

    -- Identifiers
    ["@variable"] = { fg = c.plain }, -- various variable names
    ["@variable.builtin"] = { fg = c.keyword }, -- built-in variable names (e.g. this, self)
    ["@variable.parameter"] = { fg = c.declaration_other }, -- parameters of a function
    ["@variable.parameter.builtin"] = { fg = "#00ff00" }, -- special parameters (e.g. _, it)
    ["@variable.member"] = { fg = c.declaration_other }, -- object and struct fields

    ["@constant"] = { fg = c.identifier_constant }, -- constant identifiers
    ["@constant.builtin"] = { fg = c.keyword }, -- built-in constant values
    ["@constant.macro"] = { fg = c.identifier_macro }, -- constants defined by the preprocessor

    ["@module"] = { fg = c.plain }, -- modules or namespaces
    ["@module.builtin"] = { fg = c.plain }, -- built-in modules or namespaces
    ["@label"] = { fg = "#00ff00" }, -- GOTO and other labels (e.g. label: in C), including heredoc labels

    -- Literals
    ["@string"] = { fg = c.string }, -- string literals
    ["@string.documentation"] = { fg = "#00ff00" }, -- string documenting code (e.g. Python docstrings)
    ["@string.regexp"] = { fg = "#00ff00" }, -- regular expressions
    ["@string.escape"] = { fg = "#00ff00" }, -- escape sequences
    ["@string.special"] = { fg = "#00ff00" }, -- other special strings (e.g. dates)
    ["@string.special.symbol"] = { fg = "#00ff00" }, -- symbols or atoms
    ["@string.special.path"] = { fg = "#00ff00" }, -- filenames
    ["@string.special.url"] = { fg = "#00ff00" }, -- URIs (e.g. hyperlinks)

    ["@character"] = { fg = c.character }, -- character literals
    ["@character.special"] = { fg = "#00ff00" }, -- special characters (e.g. wildcards)

    ["@boolean"] = { fg = c.keyword }, -- boolean literals
    ["@number"] = { fg = c.number }, -- numeric literals
    ["@number.float"] = { fg = c.number }, -- floating-point number literals

    -- Types
    ["@type"] = { fg = c.declaration_type }, -- type or class definitions and annotations
    ["@type.builtin"] = { fg = c.identifier_type_system }, -- built-in types
    ["@type.definition"] = { fg = "#00ff00" }, -- identifiers in type definitions (e.g. typedef <type> <identifier> in C)

    ["@attribute"] = { fg = c.keyword }, -- attribute annotations (e.g. Python decorators, Rust lifetimes)
    ["@attribute.builtin"] = { fg = "#00ff00" }, -- builtin annotations (e.g. @property in Python)
    ["@property"] = { fg = "#00ff00" }, -- the key in key/value pairs

    -- Functions
    ["@function"] = { fg = c.declaration_other }, -- function definitions
    ["@function.builtin"] = { fg = c.identifier_function_system }, -- built-in functions
    ["@function.call"] = { fg = c.identifier_function }, -- function calls
    ["@function.macro"] = { fg = c.identifier_macro }, -- preprocessor macros

    ["@function.method"] = { fg = c.declaration_other }, -- method definitions
    ["@function.method.call"] = { fg = c.identifier_function }, -- method calls

    ["@constructor"] = { fg = c.identifier_class }, -- constructor calls and definitions
    ["@operator"] = { fg = c.plain }, -- symbolic operators (e.g. +, *)

    -- Keywords
    ["@keyword"] = { fg = c.keyword }, -- keywords not fitting into specific categories
    ["@keyword.coroutine"] = { fg = c.keyword }, -- keywords related to coroutines (e.g. go in Go, async/await in Python)
    ["@keyword.function"] = { fg = c.keyword }, -- keywords that define a function (e.g. func in Go, def in Python)
    ["@keyword.operator"] = { fg = c.identifier_constant_system }, -- operators that are English words (e.g. and, or)
    ["@keyword.import"] = { fg = c.keyword }, -- keywords for including or exporting modules (e.g. import, from in Python)
    ["@keyword.type"] = { fg = c.keyword }, -- keywords describing namespaces and composite types (e.g. struct, enum)
    ["@keyword.modifier"] = { fg = c.keyword }, -- keywords modifying other constructs (e.g. const, static, public)
    ["@keyword.repeat"] = { fg = c.keyword }, -- keywords related to loops (e.g. for, while)
    ["@keyword.return"] = { fg = c.keyword }, -- keywords like return and yield
    ["@keyword.debug"] = { fg = "#00ff00" }, -- keywords related to debugging
    ["@keyword.exception"] = { fg = c.keyword  }, -- keywords related to exceptions (e.g. throw, catch)

    ["@keyword.conditional"] = { fg = c.keyword }, -- keywords related to conditionals (e.g. if, else)
    ["@keyword.conditional.ternary"] = { fg = c.plain }, -- ternary operator (e.g. ?, :)

    ["@keyword.directive"] = { fg = c.preprocessor }, -- various preprocessor directives and shebangs
    ["@keyword.directive.define"] = { fg = "#00ff00" }, -- preprocessor definition directives

    -- Punctuation
    ["@punctuation.delimiter"] = { fg = c.plain }, -- delimiters (e.g. ;, ., ,)
    ["@punctuation.bracket"] = { fg = c.plain }, -- brackets (e.g. (), {}, [])
    ["@punctuation.special"] = { fg = c.plain }, -- special symbols (e.g. {} in string interpolation)

    -- Comments
    ["@comment"] = { fg = c.comment }, -- line and block comments
    ["@comment.documentation"] = { fg = c.comment_doc }, -- comments documenting code

    ["@comment.error"] = { fg = "#00ff00" }, -- error-type comments (e.g. ERROR, FIXME, DEPRECATED)
    ["@comment.warning"] = { fg = "#00ff00" }, -- warning-type comments (e.g. WARNING, FIX, HACK)
    ["@comment.todo"] = { fg = "#00ff00" }, -- todo-type comments (e.g. TODO, WIP)
    ["@comment.note"] = { fg = "#00ff00" }, -- note-type comments (e.g. NOTE, INFO, XXX)

    -- Markup
    ["@markup.strong"] = { fg = "#00ff00" }, -- bold text
    ["@markup.italic"] = { fg = "#00ff00" }, -- italic text
    ["@markup.strikethrough"] = { fg = "#00ff00" }, -- struck-through text
    ["@markup.underline"] = { fg = "#00ff00" }, -- underlined text (only for literal underline markup!)

    ["@markup.heading"] = { fg = "#00ff00" }, -- headings, titles (including markers)
    ["@markup.heading.1"] = { fg = "#00ff00" }, -- top-level heading
    ["@markup.heading.2"] = { fg = "#00ff00" }, -- section heading
    ["@markup.heading.3"] = { fg = "#00ff00" }, -- subsection heading
    ["@markup.heading.4"] = { fg = "#00ff00" }, -- and so on
    ["@markup.heading.5"] = { fg = "#00ff00" }, -- and so forth
    ["@markup.heading.6"] = { fg = "#00ff00" }, -- six levels ought to be enough for anybody

    ["@markup.quote"] = { fg = "#00ff00" }, -- block quotes
    ["@markup.math"] = { fg = "#00ff00" }, -- math environments (e.g. $ ... $ in LaTeX)

    ["@markup.link"] = { fg = "#00ff00" }, -- text references, footnotes, citations, etc.
    ["@markup.link.label"] = { fg = "#00ff00" }, -- link, reference descriptions
    ["@markup.link.url"] = { fg = "#00ff00" }, -- URL-style links

    ["@markup.raw"] = { fg = "#00ff00" }, -- literal or verbatim text (e.g. inline code)
    ["@markup.raw.block"] = { fg = "#00ff00" }, -- literal or verbatim text as a stand-alone block

    ["@markup.list"] = { fg = "#00ff00" }, -- list markers
    ["@markup.list.checked"] = { fg = "#00ff00" }, -- checked todo-style list markers
    ["@markup.list.unchecked"] = { fg = "#00ff00" }, -- unchecked todo-style list markers

    -- Diffs
    ["@diff.plus"] = { fg = "#00ff00" }, -- added text (for diff files)
    ["@diff.minus"] = { fg = "#00ff00" }, -- deleted text (for diff files)
    ["@diff.delta"] = { fg = "#00ff00" }, -- changed text (for diff files)

    -- Tags
    ["@tag"] = { fg = "#00ff00" }, -- XML-style tag names (e.g. in XML, HTML, etc.)
    ["@tag.builtin"] = { fg = "#00ff00" }, -- builtin tag names (e.g. HTML5 tags)
    ["@tag.attribute"] = { fg = "#00ff00" }, -- XML-style tag attributes
    ["@tag.delimiter"] = { fg = "#00ff00" }, -- XML-style tag delimiters

    -- LSP (https://neovim.io/doc/user/lsp.html#_lsp-highlight)
    
    ["@lsp.type.class"] = { fg = c.identifier_class }, -- Identifiers that declare or reference a class type 
    ["@lsp.type.comment"] = { link = "@comment" }, -- Tokens that represent a comment 
    ["@lsp.type.decorator"] = { fg = "#00ff00" }, -- Identifiers that declare or reference decorators and annotations 
    ["@lsp.type.enum"] = { fg = c.identifier_class }, -- Identifiers that declare or reference an enumeration type 
    ["@lsp.type.enumMember"] = { link = "@constant" }, -- Identifiers that declare or reference an enumeration property, constant, or member 
    ["@lsp.type.event"] = { fg = "#00ff00" }, -- Identifiers that declare an event property 
    ["@lsp.type.function"] = { link = "@function" }, -- Identifiers that declare a function 
    ["@lsp.type.interface"] = { fg = c.identifier_type }, -- Identifiers that declare or reference an interface type 
    ["@lsp.type.keyword"] = { link = "@keyword" }, -- Tokens that represent a language keyword 
    ["@lsp.type.macro"] = { fg = c.identifier_macro }, -- Identifiers that declare a macro 
    ["@lsp.type.method"] = { link = "@function.method" }, -- Identifiers that declare a member function or method 
    ["@lsp.type.modifier"] = { link = "@attribute" }, -- Tokens that represent a modifier 
    ["@lsp.type.namespace"] = { link = "@module" }, -- Identifiers that declare or reference a namespace, module, or package 
    ["@lsp.type.number"] = { link = "@number" }, -- Tokens that represent a number literal 
    ["@lsp.type.operator"] = { link = "@operator" }, -- Tokens that represent an operator 
    ["@lsp.type.parameter"] = { link = "@variable.parameter" }, -- Identifiers that declare or reference a function or method parameters 
    ["@lsp.type.property"] = { fg = c.identifier_variable }, -- Identifiers that declare or reference a member property, member field, or member variable 
    ["@lsp.type.regexp"] = { fg = "#00ff00" }, -- Tokens that represent a regular expression literal 
    ["@lsp.type.string"] = { link = "@string" }, -- Tokens that represent a string literal 
    ["@lsp.type.struct"] = { fg = c.identifier_class }, -- Identifiers that declare or reference a struct type 
    ["@lsp.type.type"] = { fg = "#00ff00" }, -- Identifiers that declare or reference a type that is not covered above 
    ["@lsp.type.typeParameter"] = { fg = "#00ff00" }, -- Identifiers that declare or reference a type parameter 
    ["@lsp.type.variable"] = { link = "@variable" }, -- Identifiers that declare or reference a local or global variable

    -- ["@lsp.mod.abstract"] = { fg = "#00ff00" }, -- Types and member functions that are abstract 
    -- ["@lsp.mod.async"] = { fg = "#00ff00" }, -- Functions that are marked async 
    -- ["@lsp.mod.declaration"] = { fg = "#00ff00" }, -- Declarations of symbols 
    -- ["@lsp.mod.defaultLibrary"] = { fg = "#00ff00" }, -- Symbols that are part of the standard library 
    -- ["@lsp.mod.definition"] = { fg = "#00ff00" }, -- Definitions of symbols, for example, in header files 
    -- ["@lsp.mod.deprecated"] = { fg = "#00ff00" }, -- Symbols that should no longer be used 
    -- ["@lsp.mod.documentation"] = { fg = "#00ff00" }, -- Occurrences of symbols in documentation 
    -- ["@lsp.mod.modification"] = { fg = "#00ff00" }, -- Variable references where the variable is assigned to 
    -- ["@lsp.mod.readonly"] = { fg = "#00ff00" }, -- Readonly variables and member fields (constants) 
    -- ["@lsp.mod.static"] = { fg = "#00ff00" }, -- Class members (static members) 

    ["@lsp.typemod.class.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.comment.documentation"] = { link = "@comment.documentation" },
    ["@lsp.typemod.enum.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.interface.defaultLibrary"] = { link = "@type.builtin" },
    ["@lsp.typemod.macro.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.method.defaultLibrary"] = { link = "@function.builtin" },
    -- ["@lsp.typemod.namespace.defaultLibrary"] = { link = "@module" },
    ["@lsp.typemod.property.defaultLibrary"] = { fg = c.identifier_variable_system },
    ["@lsp.typemod.struct.defaultLibrary"] = { link = "@type.builtin" },

    -- Rust LSP
    ["@lsp.type.selfKeyword"] = { link = "@variable.builtin"},
    ["@lsp.typemod.static.declaration"] = { fg = c.declaration_other },
  }
end

return M
