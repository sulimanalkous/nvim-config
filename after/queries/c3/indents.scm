;; extends

; `@pool() { ... };` inside a function is one statement: a call with a block
; attached. The expr_stmt rule above indents a statement's next lines as a
; continuation, which pushed the block one level too deep. c3fmt puts the
; block level with the call: `{` and `};` under `@pool`, the body one level in.
(expr_stmt
  (call_expr
    trailing: (compound_stmt) @indent.branch @indent.dedent))
