; extends

; Keep import names above type and semantic highlights. Do not include the keyword.
(using_directive
  (type) @module
  (#set! priority 130))

(using_directive
  (identifier) @module
  (#set! priority 130))

(namespace_declaration
  name: (_) @module
  (#set! priority 130))

(file_scoped_namespace_declaration
  name: (_) @module
  (#set! priority 130))
