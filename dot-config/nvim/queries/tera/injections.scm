; extends

((content) @injection.content
  (#not-has-parent? @injection.content frontmatter)
  (#set-tera-inner-lang!)
  (#set! injection.combined))
