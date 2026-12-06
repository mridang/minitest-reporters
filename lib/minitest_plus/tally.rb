# frozen_string_literal: true

require_relative 'printable'

module MinitestPlus
  # A counter of covered lines.
  class Tally
    LEVELS = {
      low: 'low',
      medium: 'medium',
      high: 'high',
      unknown: 'unknown'
    }.freeze

    attr_accessor :count

    def initialize(total, step, limit, factor:)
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
