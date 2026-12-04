# frozen_string_literal: true

require_relative "code/version"
require_relative "views/main_window"
require "ratatui_ruby"

# Base code module
module Code
  class Error < StandardError; end

  def self.call
    RatatuiRuby.init_terminal

    begin
      main_loop
    ensure
      RatatuiRuby.restore_terminal
    end
  end

  def self.main_loop
    loop do
      draw Views::MainWindow.call

      case RatatuiRuby.poll_event
      in { type: :key, code: "q" } | { type: :key, code: "c", modifiers: ["ctrl"] }
        break
      else
        nil
      end
    end
  end

  def self.draw(view)
    RatatuiRuby.draw do |frame|
      frame.render_widget(view, frame.area)
    end
  end
end
