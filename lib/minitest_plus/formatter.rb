# frozen_string_literal: true

module MinitestPlus
  # Formats numbers, durations and words for the reporters.
  module Formatter
    # Number of decimals that percentages and durations get when none is given.
    DEFAULT_PRECISION = 2
    # Character that follows a percentage.
    PERCENT_SIGN = '%'
    # Number of characters that truncate keeps when no limit is given.
    DEFAULT_LIMIT = 80

    # Formats a +ratio+ as a percentage with +precision+ decimals.
    #
    # @param ratio [Float] a number from 0.0 to 1.0
    # @param precision [Integer] the number of decimals to keep
    # @return [String] the percentage, such as +'12.50%'+
    def self.percentage(ratio, precision = DEFAULT_PRECISION)
      format("%.#{precision}f#{PERCENT_SIGN}", ratio * 100)
    end

    # Formats a number of +seconds+ as a short duration.
    #
    # @param seconds [Float] the time in seconds
    # @return [String] the duration, such as +'1.50s'+
    def self.duration(seconds)
      format("%.#{DEFAULT_PRECISION}fs", seconds)
    end

    # Adds an +s+ to a +word+ when the +count+ is not one.
    #
    # @param count [Integer] how many there are
    # @param word [String] the singular word
    # @return [String] the count and the word
    def self.pluralize(count, word)
      count == 1 ? "#{count} #{word}" : "#{count} #{word}s"
    end

    # Cuts a +text+ that is longer than the +limit+.
    #
    # @param text [String] the text to cut
    # @param limit [Integer] the longest text to keep
    # @return [String] the text, with an ellipsis when it was cut
    def self.truncate(text, limit = DEFAULT_LIMIT)
      text.length > limit ? "#{text[0, limit - 1]}…" : text
    end
  end

  # Raised when a report cannot be written.
  class ReportError < StandardError
    # Path of the report that failed.
    #
    # @return [String, nil] the path
    attr_reader :path

    # Creates the error with a +message+ and the +path+ of the report that failed.
    #
    # @param message [String] what went wrong
    # @param path [String, nil] the report that failed
    def initialize(message, path = nil)
      super(message)
      @path = path
    end
  end
end
