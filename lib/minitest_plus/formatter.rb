# frozen_string_literal: true

module MinitestPlus
  # Formats numbers, durations and words for the reporters.
  module Formatter
    # Number of decimals that percentages and durations get when none is given.
    DEFAULT_PRECISION = 3
    # Number of characters that truncate keeps when no limit is given.
    DEFAULT_LIMIT = 80

    # Formats a +ratio+ as a percentage with +precision+ decimals for a +locale+.
    #
    # @param ratio [Float] a number from 0.0 to 1.0
    # @param precision [Integer] the number of decimals to keep
    # @param locale [String] the locale to format for
    # @return [String] the percentage, such as +'12.50%'+
    def self.percentage(ratio, precision, locale)
      format("%.#{precision}f%%", ratio * 100)
    end

    # Adds an +s+ to a +word+ when the +count+ is not one.
    #
    # @param count [Integer] how many there are
    # @param word [String] the singular word
    # @return [String] the count and the word
    def self.pluralise(count, word)
      count == 1 ? "#{count} #{word}" : "#{count} #{word}s"
    end

    # Cuts a +text+ that is longer than DEFAULT_LIMIT.
    #
    # @param text [String] the text to cut
    # @return [String] the text, with an ellipsis when it was cut
    def self.truncate(text)
      text.length > DEFAULT_LIMIT ? "#{text[0, DEFAULT_LIMIT - 1]}…" : text
    end
  end

  # Raised when a report cannot be written.
  class ReportError < RuntimeError
    # Creates the error with a +message+.
    #
    # @param message [String] what went wrong
    def initialize(message)
      super
    end
  end
end
