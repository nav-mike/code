# frozen_string_literal: true

require_relative "code/version"
require 'ratatui_ruby'

module Code
  class Error < StandardError; end
  # Your code goes here...

  def self.call
    RatatuiRuby.init_terminal

    begin
      loop do
        view = RatatuiRuby::Widgets::Paragraph.new(
          text: "Hello, Ratatui! Press 'q' to quit.",
          alignment: :center,
          block: RatatuiRuby::Widgets::Block.new(
            title: "My Ruby TUI App",
            title_alignment: :center,
            borders: [:all],
            border_style: { fg: "cyan" },
            style: { fg: "white" }
          )
        )

        RatatuiRuby.draw do |frame|
          frame.render_widget(view, frame.area)
        end

        case RatatuiRuby.poll_event
        in { type: :key, code: "q" } | { type: :key, code: "c", modifiers: ["ctrl"] }
          break
        else
          nil
        end

        RatatuiRuby.guard_io do
          # ...
        end
      end
    ensure
      RatatuiRuby.restore_terminal
    end
  end
end
