require "test_helper"

class SiteStructureTest < ActionDispatch::IntegrationTest
  test "main navigation links to every section of the site" do
    get root_path
    [ what_we_do_path, how_we_work_path, projects_path, community_path, about_path ].each do |path|
      assert_select "header nav a[href=?]", path
    end
    assert_select "header nav a[href=?]", community_path(anchor: "membership")
  end

  test "current section is marked in the navigation" do
    get how_we_work_path
    assert_select "header nav a[aria-current=page][href=?]", how_we_work_path
  end

  test "home asks what brings you to the Playground and keeps the four intentions" do
    get root_path
    assert_select "h1", /What wants to come/
    assert_select "[data-controller=intent] h2", "What brings you to the Playground?"
    assert_select "[data-intent-target=card]", 4
    assert_select "[data-intent-target=panel]:not([hidden])", 1
    %w[Freedom Curiosity Welcome Meeting Meaning].each { |value| assert_select "h3", value }
  end

  test "home presents the three playgrounds" do
    get root_path(locale: :nl)
    %w[personal organizational collective].each do |key|
      assert_select "a[href=?]", what_we_do_path(locale: :nl, anchor: key)
    end
  end

  test "pages have their own title and description" do
    get community_path
    assert_select "title", "The Community — Playground Amsterdam"
    assert_select "meta[name=description][content*=?]", "Membership"
    assert_select "link[rel=alternate][hreflang=nl]"
  end

  test "membership is shown as being shaped while no forms are defined" do
    get community_path
    assert_select "#membership", /Being shaped/
    assert_select "#giving-back"
  end

  test "contact falls back to the gatherings calendar without an email address" do
    get about_path
    assert_select "#partners a[href=?]", Rails.configuration.x.calendar_url
  end

  test "earlier experiments are marked as archive" do
    %w[/members /governance /token].each do |path|
      get path
      assert_select "aside[role=note]", /earlier experiment/
    end
  end

  test "about introduces the initiator in both languages" do
    get about_path
    assert_select "#initiator h2", "Bart Bloemers"
    assert_select "#initiator em", "As It Is in Heaven"
    get about_path(locale: :nl)
    assert_select "#initiator", /niet vóór elkaar, maar mét elkaar/
  end
end
