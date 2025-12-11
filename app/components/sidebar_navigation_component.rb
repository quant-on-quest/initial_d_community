# frozen_string_literal: true

class SidebarNavigationComponent < ViewComponent::Base
  renders_one :logo, ->(css: "flex items-center gap-1 px-3", &block) do
    content_tag :div, class: css, &block
  end

  renders_one :toggle_button, ->(css: "absolute top-0 left-full", &block) do
    content_tag :button, data: { action: "data-attribute#toggle" }, class: class_names("flex", css), &block
  end

  renders_many :sections, ->(name: nil, link_items_css: "flex flex-col px-3 mt-1 gap-1", link_css: nil, collapsible: false) do
    SectionComponent.new(name: name, theme: @theme, link_items_css: link_items_css, link_css: link_css, collapsible: collapsible)
  end
  renders_one :trailer

  def initialize(theme: "light", background_color: "bg-white", width: "w-1/3 max-w-[33.3333%]")
    @theme = theme.inquiry
    @background_color = background_color
    @width = width
  end

  def container_css
    class_names(
      "relative flex flex-col justify-between h-screen py-4 group/navigation transition ease-in-out duration-200 data-[hide-menu]/navigation:-translate-x-full",
      @width,
      @background_color,
      {
        "border-r border-gray-100": @theme == "light"
      }
    )
  end

  private

  class SectionComponent < ViewComponent::Base
    def initialize(theme:, name: nil, collapsible: false, link_items_css: nil, link_css: nil)
      @name = name
      @theme = theme
      @collapsible = collapsible
      @link_items_css = link_items_css
      @link_css = link_css
    end

    renders_many :links, ->(current_page: false, href: nil, data: {}, &block) do
      link_to href, class: link_css, data: data, &block
    end

    def call
      @collapsible ? collapsible_section : static_section
    end

    private

    def collapsible_section
      render AccordionComponent.new(wrapper_css: "mt-6") do |accordion|
        if @name.present? && collapsible?
          accordion.with_closed_icon do
            helpers.icon("chevron-down", inline_component: true, class: "size-3")
          end
        end
        accordion.with_item(summary: @name, css: class_names("px-12 text-xs font-medium", { "text-black/40": @theme.light?, "text-white/60": @theme.dark? })) do
          link_items
        end
      end
    end

    def static_section
      tag.div class: "mt-6" do
        concat section_heading

        concat link_items
      end
    end

    def section_heading
      return if @name.blank?

      tag.h5 @name, class: class_names("px-12 text-xs font-medium", { "text-black/40": @theme.light?, "text-white/60": @theme.dark? })
    end

    def link_items
      tag.ul safe_join(links.map { |link| tag.li(link) }), class: "flex flex-col px-3 mt-1 gap-1"
    end

    def link_css
      class_names(
        {
          "#{@link_css}": @link_css.present?,
          "flex justify-between truncate ml-7 pr-2 pl-2 py-1.5 text-sm font-medium rounded-sm transition ease-in-out duration-200": @link_css.blank?,
          "text-gray-700 hover:bg-gray-50": @theme.light?,
          "text-gray-200 hover:bg-black/25": @theme.dark?,
          "bg-gray-50": @current_page && @theme.light?,
          "bg-black/25": @current_page && @theme.dark?
        }
      )
    end

    def collapsible? = @collapsible == true
  end
end
