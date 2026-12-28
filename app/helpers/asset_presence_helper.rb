module AssetPresenceHelper
  FRAME_EXTENSIONS = %w[.jpg .jpeg .png .webp].freeze
  LOGO_EXTENSIONS  = %w[.svg .png .jpg .jpeg .webp].freeze
  LOGO_LABELS = {
    "anaconda" => "Anaconda",
    "androidstudio" => "Android Studio",
    "anthropic" => "Claude / MCP",
    "blender" => "Blender",
    "burpsuite" => "BurpSuite",
    "chakraui" => "Chakra UI",
    "cloudflareworkers" => "Cloudflare",
    "django" => "Django",
    "docker" => "Docker",
    "eclipseide" => "Eclipse",
    "figma" => "Figma",
    "framer" => "Framer",
    "istio" => "Istio",
    "kubernetes" => "Kubernetes",
    "laravel" => "Laravel",
    "mongodb" => "MongoDB",
    "mysql" => "MySQL",
    "nextdotjs" => "Next.js",
    "owasp" => "OWASP",
    "postgresql" => "PostgreSQL",
    "postman" => "Postman",
    "python" => "Python",
    "react" => "React",
    "redis" => "Upstash Redis",
    "resend" => "Resend",
    "ruby" => "Ruby",
    "rubyonrails" => "Rails",
    "rust" => "Rust",
    "sap" => "SAP",
    "sentry" => "Sentry",
    "stripe" => "Stripe",
    "supabase" => "Supabase",
    "tailwindcss" => "Tailwind",
    "typescript" => "TypeScript",
    "unity" => "Unity",
    "vercel" => "Vercel",
    "vite" => "Vite",
    "xampp" => "XAMPP"
  }.freeze

  mattr_accessor :images_root, default: Rails.root.join("app/assets/images")

  def asset_image_exists?(relative_path)
    return false if relative_path.blank?

    root = Pathname.new(AssetPresenceHelper.images_root)
    candidate = root.join(relative_path.to_s).cleanpath
    candidate.to_s.start_with?(root.to_s) && File.file?(candidate)
  end

  def image_or_todo(relative_path, alt:, todo_label: "TODO: add photo", **options)
    if asset_image_exists?(relative_path)
      image_tag(relative_path, alt: alt, **options)
    else
      content_tag(:div, todo_label, class: "todo-box", role: "img", aria: { label: alt })
    end
  end

  def photography_frames
    frames_dir = Pathname.new(AssetPresenceHelper.images_root).join("frames")
    return [] unless Dir.exist?(frames_dir)

    captions = frame_captions
    files = Dir.children(frames_dir)
      .select { |name| FRAME_EXTENSIONS.include?(File.extname(name).downcase) && File.file?(frames_dir.join(name)) }
      .sort

    files.each_with_index.map do |filename, index|
      {
        filename: filename,
        asset_path: "frames/#{filename}",
        number: format("%02d", index + 1),
        caption: captions[filename].presence
      }
    end
  end

  def project_image_asset_path(project)
    projects_dir = Pathname.new(AssetPresenceHelper.images_root).join("projects")
    return nil unless Dir.exist?(projects_dir)

    match = Dir.children(projects_dir).sort.find do |name|
      File.basename(name, ".*") == project.slug &&
        FRAME_EXTENSIONS.include?(File.extname(name).downcase) &&
        File.file?(projects_dir.join(name))
    end

    match ? "projects/#{match}" : nil
  end

  def education_photos(education)
    dir = Pathname.new(AssetPresenceHelper.images_root).join("educations", education.slug)
    return [] unless Dir.exist?(dir)

    meta_by_image = {}
    Array(education.highlights).each do |item|
      if item.is_a?(Hash) && item["image"].present?
        meta_by_image[item["image"].downcase] = item
      end
    end

    files = Dir.children(dir)
      .select { |name| FRAME_EXTENSIONS.include?(File.extname(name).downcase) && File.file?(dir.join(name)) }
      .sort_by { |name| [ name.scan(/\d+/).first.to_i, name.downcase ] }

    files.each_with_index.map do |filename, index|
      meta = meta_by_image[filename.downcase] || {}
      {
        filename: filename,
        asset_path: "educations/#{education.slug}/#{filename}",
        number: format("%02d", index + 1),
        title: meta["title"].presence,
        issuer: meta["issuer"].presence,
        url: meta["url"].presence
      }
    end
  end

  def skill_logos
    dir = Pathname.new(AssetPresenceHelper.images_root).join("logos")
    return [] unless Dir.exist?(dir)

    Dir.children(dir)
      .select { |name| LOGO_EXTENSIONS.include?(File.extname(name).downcase) && File.file?(dir.join(name)) }
      .sort
      .map do |filename|
        key = File.basename(filename, ".*").downcase
        {
          filename: filename,
          asset_path: "logos/#{filename}",
          label: LOGO_LABELS[key] || File.basename(filename, ".*").tr("_-", " ").titleize
        }
      end
  end

  def education_logo_path(education)
    path = "educations/logos/#{education.slug}.png"
    asset_image_exists?(path) ? path : nil
  end

  def education_color_logo_path(education)
    path = "educations/logos/#{education.slug}-color.png"
    asset_image_exists?(path) ? path : nil
  end

  def organization_logo_path(organization)
    path = "organizations/logos/#{organization.slug}.png"
    asset_image_exists?(path) ? path : nil
  end

  def organization_color_logo_path(organization)
    path = "organizations/logos/#{organization.slug}-color.png"
    asset_image_exists?(path) ? path : nil
  end

  def organization_photos(organization)
    dir = Pathname.new(AssetPresenceHelper.images_root).join("organizations", organization.slug)
    return [] unless Dir.exist?(dir)

    files = Dir.children(dir)
      .select { |name| FRAME_EXTENSIONS.include?(File.extname(name).downcase) && File.file?(dir.join(name)) }
      .sort_by { |name| [ name.scan(/\d+/).first.to_i, name.downcase ] }

    files.each_with_index.map do |filename, index|
      {
        filename: filename,
        asset_path: "organizations/#{organization.slug}/#{filename}",
        number: format("%02d", index + 1)
      }
    end
  end

  def hero_portraits
    candidates = [
      { path: "winston.jpg", alt: "Portrait of #{Site.name}", position: "center top" },
      { path: "winston-graduation.jpg", alt: "#{Site.name} on graduation day at ITS Surabaya", position: "center 65%" }
    ]
    candidates.select { |item| asset_image_exists?(item[:path]) }
  end

  def resume_available?
    File.file?(Rails.root.join("public/resume.pdf"))
  end

  private
    def frame_captions
      path = Rails.root.join("config/frames.yml")
      return {} unless File.file?(path)

      loaded = YAML.safe_load_file(path)
      loaded.is_a?(Hash) ? loaded : {}
    rescue Psych::SyntaxError
      {}
    end
end
