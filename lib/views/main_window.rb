# frozen_string_literal: true

require "ratatui_ruby"

module Code
  module Views
    # Main view (window). Show the basic ui.
    class MainWindow
      class << self
        def call
          RatatuiRuby::Widgets::Paragraph.new(
            text: "Hello, Ratatui! Press 'q' to quit.",
            alignment: :center,
            block: block
          )
        end

        private

        def block
          RatatuiRuby::Widgets::Block.new(
            title: "My Ruby TUI App",
            title_alignment: :center,
            borders: [:all],
            border_style: { fg: "cyan" },
            style: { fg: "white" }
          )
        end
      end
    end
  end
end
