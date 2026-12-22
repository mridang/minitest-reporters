# frozen_string_literal: true

# Second spike fixture for the v21 round.
module SpikeApi2
  # Helper mixin.
  module Helper
    # Helps.
    def help; end
  end

  # Old parent.
  class OldParent
    # Parent method.
    def parent_m; end

    # Moves.
    def moves; end
  end

  # New parent.
  class NewParent
    # Other method.
    def other_m; end
  end

  # Add method.
  class N01
    # One.
    def one; end

    # Two.
    def two; end
  end

  # Class method kw add.
  class N02
    # Run.
    def self.run(a, x: 1); end
  end

  # Doc only.
  class N03
    # New doc that is longer.
    def run; end
  end

  # Constant add.
  module N04
    # Stays.
    KEEP = 1
    # Added.
    ADDED = 2
  end

  # Body change.
  class N05
    # Run.
    def run
      v = 1
      v + 1
    end
  end

  # Private rename.
  class N06
    # Public.
    def pub; end

    private

    # Hidden.
    def hidden; end
  end

  # Private to public.
  class N07
    # Run.
    def run; end
    public :run
  end

  # Alias add.
  class N08
    # Run.
    def run; end
    alias go run
  end

  # Reader add.
  class N09
    # Added.
    attr_reader :extra
    # Own.
    def own; end
  end

  # Reorder.
  class N10
    # Second.
    def second; end

    # First.
    def first; end
  end

  # Include add.
  class N11
    include Helper
    # Own.
    def own; end
  end

  # Ctor optional add.
  class N12
    # Init.
    def initialize(a, b = 1); end
  end

  # Block add.
  class N13
    # Run.
    def run(a, &blk); end
  end

  # Splat add class method.
  class N14
    # Run.
    def self.run(a, *rest); end
  end

  # Block rename.
  class N15
    # Run.
    def run(&callback); end
  end

  # Nested add.
  class N16
    # Nested.
    class Inner
      # Run.
      def run; end
    end

    # Own.
    def own; end
  end

  # Singleton add.
  class N17
    class << self
      # Built.
      def built; end
    end

    # Own.
    def own; end
  end

  # Predicate add.
  class N18
    # Ready.
    def ready?; end

    # Own.
    def own; end
  end

  # Operator add.
  class N19
    # Compare.
    def <=>(other); end

    # Own.
    def own; end
  end

  # Positional rename class method.
  class N20
    # Run.
    def self.run(one, two); end
  end

  # Nested constant add.
  module N21
    # Inner.
    module Inner
      # Kept.
      KEPT = 1
      # Added.
      EXTRA = 2
    end
  end

  # Subclass add parent.
  class N22 < Object
    # Own.
    def own; end
  end

  # Protected add.
  class N23
    # Own.
    def own; end

    protected

    # Guarded.
    def guarded; end
  end

  # Move to parent.
  class N24 < OldParent
  end

  # Constant doc.
  module N25
    # New doc.
    VALUE = 1
  end

  # Ctor keyword add.
  class N26
    # Init.
    def initialize(a:, b: 2); end
  end

  # Lambda body.
  class N27
    # Callable.
    def call(x)
      x.to_s
    end
  end

  # Remove method.
  class B01
    # Keep.
    def keep; end

    # Gone.
    def gone; end
  end

  # Remove class.
  class B02
    # Run.
    def run; end
  end

  # Remove module.
  module B03
    # Run.
    def run; end
  end

  # Remove constant.
  module B04
    # Gone.
    GONE = 1
    # Kept.
    KEPT = 2
  end

  # Rename method.
  class B05
    # Old.
    def old_name; end
  end

  # Remove accessor.
  class B06
    # Gone.
    attr_accessor :gone
  end

  # Accessor to reader.
  class B07
    # Value.
    attr_accessor :value
  end

  # Required param added.
  class B08
    # Run.
    def run(a); end
  end

  # Optional removed.
  class B09
    # Run.
    def run(a, b = 1); end
  end

  # Keyword removed.
  class B10
    # Run.
    def run(a, flag: true); end
  end

  # Keyword required added.
  class B11
    # Run.
    def run(a); end
  end

  # Public to private.
  class B12
    # Run.
    def run; end
  end

  # Public to protected.
  class B13
    # Run.
    def run; end
  end

  # Class method removed.
  class B14
    # Gone.
    def self.gone; end
    # Kept.
    def self.kept; end
  end

  # Superclass changed.
  class B15 < OldParent
    # Own.
    def own; end
  end

  # Include removed.
  class B16
    include Helper
    # Own.
    def own; end
  end

  # Class to module.
  class B17
    # Run.
    def run; end
  end

  # Nested class removed.
  class B18
    # Inner.
    class Inner
      # Run.
      def run; end
    end
  end

  # Positional removed.
  class B19
    # Run.
    def run(a, b); end
  end

  # Positional to required keyword.
  class B20
    # Run.
    def run(a, b); end
  end

  # Remove writer.
  class B21
    # Value.
    attr_writer :value
  end

  # Remove singleton method.
  module B22
    # Gone.
    def self.gone; end
  end

  # Constant removed from class.
  class B23
    # Limit.
    LIMIT = 3
    # Own.
    def own; end
  end

  # Remove operator.
  class B24
    # Add.
    def +(other); end
  end

  # Remove predicate.
  class B25
    # Check.
    def valid?; end
  end
end
