# Pure-Janet JetBrains-style language intelligence for c.

(def- c-keywords ["auto" "break" "case" "char" "const" "continue" "default" "do" "double" "else" "enum" "extern" "float" "for" "goto" "if" "inline" "int" "long" "return" "short" "signed" "sizeof" "static" "struct" "switch" "typedef" "union" "unsigned" "void" "volatile" "while" "#include" "#define"])
(def- c-stdlib ["printf" "fprintf" "snprintf" "malloc" "calloc" "realloc" "free" "memcpy" "memset" "strlen" "strcmp" "fopen" "fclose" "assert"])
(def- c-symbol-rules [["struct " "struct"] ["enum " "enum"] ["typedef " "class"] ["#define " "constant"]])
(def- c-import-prefixes ["#include "])

(lang-intel/define "c"
  {:keywords c-keywords
    :completions (janet-intel/context-completions "c" c-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "c" buf path text c-symbol-rules c-import-prefixes))
    :hover (janet-intel/hover-with-ast "c")
    :inspections [(janet-intel/todo-inspection "c")
                  (janet-intel/trailing-ws-inspection "c")]
    :intentions [(janet-intel/flip-eq-intention "c")
                 (janet-intel/doc-comment-intention "c" "//")]})
