# frozen_string_literal: true

class EmptyStateComponent < ViewComponent::Base
  renders_one :leader
  renders_one :header, -> (level: "h4", &block) do
    content_tag(level, class: "text-base font-semibold tracking-tight text-gray-800 sm:text-lg", &block)
  end
  renders_many :actions, -> (&block) do
    content_tag :li, class: class_names("block col-span-3", {}), &block
  end

  def initialize(container_css: "flex flex-col px-4 py-6 mx-auto text-center border border-gray-200 rounded-lg", header_css: "flex flex-col items-center gap-2", max_width_container: "max-w-xl")
    @container_css = container_css
    @max_width_container = max_width_container
  end

  def actions_css
    class_names(
      "mt-6",
      {
        "flex justify-center": one_action?,
        "grid gid-cols-12 md:grid-cols-6 gap-2": many_actions?
      }
    )
  end

  private

  def one_action?
    actions_count == 1
  end

  def many_actions?
    actions_count > 1
  end

  def actions_count
    @actions_count ||= actions.count
  end
end
