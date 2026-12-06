# frozen_string_literal: true

require_relative 'printable'

module MinitestPlus
  # A counter of covered lines.
  class Tally
    LEVELS = {
      low: 'low',

      high: 'good',
      unknown: 'unknown'
    }.freeze

    attr_accessor :count

    def initialize(total, step, limit, factor:)
      raise TypeError, 'total must be an Integer' unless total.is_a?(Integer)

      @count = total
      @step = step
      @limit = limit
      @scale = factor
    end

    def doubled
      raise NotImplementedError, 'subclass must define doubled'
    end

    public :doubled

  end
end
