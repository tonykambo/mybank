# Agent Instructions

- .specify/memory/constitution.md is binding for ALL changes, including
  small fixes that skip the spec workflow. Read it before changing code.
- .specify/memory/product-vision.md is direction/context only — never a spec.
- docs/security/masvs-mapping.md is the security control mapping the
  constitution's Principle 4 points to; update it in the same PR as any
  change that affects a control's status.
- Design source: screens and design tokens come from the Figma desktop app
  via its local MCP server. Read designs with get_design_context on my
  CURRENT selection (ask me to re-select when you need a different frame).
  If the design context comes back truncated, fall back to get_metadata for
  a node map, then get_screenshot for a visual reference.
  Read tokens with get_variable_defs — it returns only variables bound in
  the selection; for a full-collection read, use the _TokenSheet frame.
  Never invent layout from spec text when a designed frame exists.
