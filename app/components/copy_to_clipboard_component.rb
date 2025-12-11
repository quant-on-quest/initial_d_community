# frozen_string_literal: true

class CopyToClipboardComponent < ViewComponent::Base
  renders_one :button, ->(css: nil, &block) do
    content_tag(:button, class: class_names("group-data-[copy-to-clipboard-is-copied-value='true']/clipboard:hidden flex", css), &block)
  end

  renders_one :success_button, ->(css: nil, &block) do
    content_tag(:button, class: class_names("hidden group-data-[copy-to-clipboard-is-copied-value='true']/clipboard:flex", css), &block)
  end

  def initialize(container_css: "cursor-pointer")
    @container_css = container_css
  end

  erb_template <<-ERB
    <%= tag.div data: {controller: "copy-to-clipboard", action: "click->copy-to-clipboard#copy"}, class: class_names("group/clipboard", @container_css) do %>
      <%= tag.span content, data: {copy_to_clipboard_target: "source"}, class: "contents" %>

      <%= button %>
      <%= success_button %>
    <% end %>
  ERB
end
