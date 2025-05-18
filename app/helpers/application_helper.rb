module ApplicationHelper
  def logo_svg(w = 100, h = 50)
    image_tag "logo_blog.svg", width: w, height: h, alt: "Blog"
  end
end
