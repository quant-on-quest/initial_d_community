module SystemMonitorsHelper
  def heartbeat_dot(datetime)
    if Time.now - datetime > 5.minute
      color = "bg-red-400"
    else
      color = "bg-emerald-400"
    end
    safe_join([
      content_tag(:span, "", class: "absolute inline-flex w-full h-full rounded-full opacity-75 #{color} animate-ping"),
      content_tag(:span, "", class: "relative inline-flex w-2 h-2 rounded-full #{color}")
    ])
  end
end
