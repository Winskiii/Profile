module ApplicationHelper
  SAFE_HTTPS_URL = %r{\Ahttps://[^\s]+\z}

  # Returns the URL only if it is a valid HTTPS URL (guards against javascript: URLs).
  def safe_external_url(url)
    value = url.to_s.strip
    value.match?(SAFE_HTTPS_URL) ? value : nil
  end
end
