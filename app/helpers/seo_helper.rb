module SeoHelper
  def page_title
    if content_for?(:title)
      "#{content_for(:title)} — #{Site.name}"
    else
      "#{Site.name} — #{Site.role_line}"
    end
  end

  def page_description
    content_for(:description).presence || Site.description
  end

  def canonical_url
    return content_for(:canonical) if content_for?(:canonical)

    base = Site.base_url.to_s.chomp("/")
    path = request.path == "/" ? "/" : request.path.chomp("/")
    "#{base}#{path}"
  end

  def og_image_url
    return unless asset_image_exists?("og.png")

    "#{Site.base_url.to_s.chomp('/')}#{image_path('og.png')}"
  end

  def person_json_ld
    {
      "@context" => "https://schema.org",
      "@type" => "Person",
      "name" => Site.name,
      "jobTitle" => Site.role_line,
      "description" => Site.description,
      "url" => Site.base_url,
      "email" => "mailto:#{Site.email}",
      "sameAs" => [ Site.linkedin_url, Site.github_url ].compact,
      "alumniOf" => {
        "@type" => "CollegeOrUniversity",
        "name" => "Institut Teknologi Sepuluh Nopember"
      },
      "worksFor" => {
        "@type" => "Organization",
        "name" => "Duniatex Group"
      },
      "address" => {
        "@type" => "PostalAddress",
        "addressRegion" => "Central Java",
        "addressCountry" => "ID"
      }
    }
  end
end
