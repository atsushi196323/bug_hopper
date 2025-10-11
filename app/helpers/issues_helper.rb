module IssuesHelper
  def status_badge(status)
    colors = {
      "open" => "#3498db",
      "in_progress" => "#f39c12",
      "done" => "#27ae60"
    }
    color = colors[status] || "#95a5a6"
    content_tag(:span, status.humanize, style: "display: inline-block; background: #{color}; color: white; padding: 3px 10px; border-radius: 12px; font-size: 0.85em; font-weight: 500;")
  end

  def priority_badge(priority)
    colors = {
      "low" => "#95a5a6",
      "medium" => "#f39c12",
      "high" => "#e74c3c"
    }
    color = colors[priority] || "#95a5a6"
    content_tag(:span, priority.humanize, style: "display: inline-block; background: #{color}; color: white; padding: 3px 10px; border-radius: 12px; font-size: 0.85em; font-weight: 500;")
  end
end
