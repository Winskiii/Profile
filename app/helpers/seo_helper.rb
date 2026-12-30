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
    base = Site.base_url.to_s.chomp("/")
    portrait_url = asset_image_exists?("winston.jpg") ? "#{base}#{image_path('winston.jpg')}" : nil

    person = {
      "@type" => "Person",
      "@id" => "#{base}/#person",
      "name" => Site.name,
      "alternateName" => [ Site.short_name, "Winston Juliand", "Winskiii" ],
      "jobTitle" => Site.role_line,
      "description" => Site.description,
      "url" => "#{base}/",
      "email" => "mailto:#{Site.email}",
      "sameAs" => [ Site.linkedin_url, Site.github_url, Site.cal_url ].compact_blank,
      "knowsAbout" => [
        "SAP ABAP", "SAP BTP", "Next.js", "React", "TypeScript",
        "Laravel", "Ruby on Rails", "PostgreSQL", "AWS Lightsail",
        "Cloudflare Workers", "OWASP"
      ],
      "alumniOf" => [
        {
          "@type" => "CollegeOrUniversity",
          "name" => "Institut Teknologi Sepuluh Nopember",
          "sameAs" => "https://www.its.ac.id/"
        },
        {
          "@type" => "HighSchool",
          "name" => "SMA Kolese Loyola"
        }
      ],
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
    person["image"] = portrait_url if portrait_url

    {
      "@context" => "https://schema.org",
      "@graph" => [
        {
          "@type" => "WebSite",
          "@id" => "#{base}/#website",
          "url" => "#{base}/",
          "name" => Site.name,
          "description" => Site.description,
          "inLanguage" => "en",
          "publisher" => { "@id" => "#{base}/#person" }
        },
        {
          "@type" => "ProfilePage",
          "@id" => "#{base}/#profilepage",
          "url" => "#{base}/",
          "name" => "#{Site.name} — #{Site.role_line}",
          "isPartOf" => { "@id" => "#{base}/#website" },
          "mainEntity" => { "@id" => "#{base}/#person" }
        },
        person
      ]
    }
  end
end
