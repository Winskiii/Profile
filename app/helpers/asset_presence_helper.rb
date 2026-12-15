module AssetPresenceHelper
  FRAME_EXTENSIONS = %w[.jpg .jpeg .png .webp].freeze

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
