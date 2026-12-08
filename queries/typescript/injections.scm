; extends

(call_expression
  function: (await_expression
    (identifier) @graphql_function)
  type_arguments: (type_arguments)
  arguments: (arguments
    (template_string
      (string_fragment) @injection.content))
  (#eq? @graphql_function "gql")
  (#set! injection.language "graphql"))
