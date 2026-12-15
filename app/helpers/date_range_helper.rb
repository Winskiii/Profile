module DateRangeHelper
  def format_date_range(starts_on, ends_on, current: false)
    return if starts_on.blank?

    start_str = starts_on.strftime("%b %Y")
    end_str =
      if current
        "Present"
      elsif ends_on.present?
        ends_on.strftime("%b %Y")
      end

    end_str ? "#{start_str} – #{end_str}" : start_str
  end
end
