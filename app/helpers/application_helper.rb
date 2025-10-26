module ApplicationHelper
  def bootstrap_color(type)
    case type.to_sym
    when :notice then "success"
    when :alert then "warning"
    when :error then "danger"
    else "primary"
    end
  end
end
