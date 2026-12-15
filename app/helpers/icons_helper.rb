module IconsHelper
  # Minimal custom inline SVG marks only (arrows). Never icon libraries.
  def arrow_mark(css_class: "mark")
    content_tag(:svg, class: css_class, viewBox: "0 0 12 12", fill: "none", "aria-hidden": "true") do
      tag.path(d: "M1 6h10M7 2l4 4-4 4", stroke: "currentColor", "stroke-width": "1.2", "stroke-linecap": "square")
    end
  end

  def external_mark(css_class: "mark mark--ext")
    content_tag(:svg, class: css_class, viewBox: "0 0 12 12", fill: "none", "aria-hidden": "true") do
      tag.path(d: "M3 2h7v7M10 2L2 10", stroke: "currentColor", "stroke-width": "1.2", "stroke-linecap": "square")
    end
  end

  def back_mark(css_class: "mark")
    content_tag(:svg, class: css_class, viewBox: "0 0 12 12", fill: "none", "aria-hidden": "true") do
      tag.path(d: "M11 6H1M5 2L1 6l4 4", stroke: "currentColor", "stroke-width": "1.2", "stroke-linecap": "square")
    end
  end
end
