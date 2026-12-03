module ApplicationHelper
  # Main navigation, in the order of the site structure
  MAIN_NAV = %i[what_we_do how_we_work projects community about].freeze

  def page_title
    title = content_for(:title)
    title.present? ? "#{title} — Playground Amsterdam" : "Playground Amsterdam — #{t('global.meta.tagline')}"
  end

  def page_description
    content_for(:description).presence || t("global.meta.description")
  end

  def nav_link_to(page, **options)
    current = controller_name == "pages" && action_name == page.to_s
    link_to t("global.menu.#{page}"), send("#{page}_path"), **options, aria: { current: (current ? "page" : nil) }
  end

  # Where people can reach us: email once configured, otherwise the gatherings calendar
  def contact_href
    email = Rails.configuration.x.contact_email
    email ? "mailto:#{email}" : Rails.configuration.x.calendar_url
  end

  def contact_label
    Rails.configuration.x.contact_email ? t("global.contact.email") : t("global.contact.gathering")
  end

  def calendar_url
    Rails.configuration.x.calendar_url
  end
end
