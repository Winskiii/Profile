require "net/http"
require "nokogiri"

# Fetches and caches public GitHub contribution activity for the portfolio heatmap.
# Auto-refreshes every 6 hours with zero API token required.
class GithubContributions
  USERNAME = "Winskiii".freeze
  ENDPOINT = URI("https://github.com/users/#{USERNAME}/contributions").freeze
  WEEKS_TO_SHOW = 20

  def self.fetch
    return fallback_data if Rails.env.test?

    Rails.cache.fetch("github_contributions/#{USERNAME}/v1", expires_in: 6.hours) do
      fetch_from_github
    end
  rescue StandardError => e
    Rails.logger.warn("[GitHubHeatmap] Fetch failed: #{e.class}: #{e.message}")
    fallback_data
  end

  def self.fetch_from_github
    http = Net::HTTP.new(ENDPOINT.host, ENDPOINT.port)
    http.use_ssl = true
    http.open_timeout = 3
    http.read_timeout = 4

    request = Net::HTTP::Get.new(ENDPOINT)
    request["User-Agent"] = "WinstonPortfolio/1.0"
    request["Accept"] = "text/html"

    response = http.request(request)
    return fallback_data unless response.is_a?(Net::HTTPSuccess)

    parse_html(response.body)
  end

  def self.parse_html(html)
    doc = Nokogiri::HTML5(html)

    total_match = html.match(/([\d,]+)\s+contributions?\s+in the last year/i)
    total = total_match ? total_match[1] : nil

    tooltips = {}
    doc.css("tool-tip[for]").each do |tip|
      tooltips[tip["for"]] = tip.text.squish
    end

    days = doc.css("td.ContributionCalendar-day[data-date]").map do |td|
      date = Date.iso8601(td["data-date"])
      level = td["data-level"].to_i.clamp(0, 4)
      tip = tooltips[td["id"]].presence || default_label(date, level)
      { date: date, level: level, label: tip }
    end.sort_by { |d| d[:date] }

    return fallback_data if days.empty?

    weeks = build_weeks(days).last(WEEKS_TO_SHOW)
    { username: USERNAME, total: total, weeks: weeks }
  end

  def self.build_weeks(days)
    # Group into 7-day rows (Sun..Sat) with optional month label when a new month starts.
    grouped = days.chunk { |d| d[:date] - d[:date].wday }.map { |_, week_days| week_days }
    last_month = nil

    grouped.map do |week_days|
      slots = Array.new(7)
      week_days.each { |d| slots[d[:date].wday] = d }

      first_day = week_days.first[:date]
      month_label =
        if first_day.month != last_month
          last_month = first_day.month
          first_day.strftime("%b")
        end

      { month: month_label, days: slots }
    end
  end

  def self.default_label(date, level)
    prefix = level.zero? ? "No contributions" : "Activity level #{level}"
    "#{prefix} on #{date.strftime('%b %-d, %Y')}"
  end

  def self.fallback_data
    today = Date.current
    days = (0...(WEEKS_TO_SHOW * 7)).map do |offset|
      date = today - ((WEEKS_TO_SHOW * 7) - 1 - offset)
      { date: date, level: 0, label: default_label(date, 0) }
    end
    { username: USERNAME, total: nil, weeks: build_weeks(days).last(WEEKS_TO_SHOW) }
  end
end
