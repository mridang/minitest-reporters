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
  end

  # Class method kw add.
  class N02
    # Run.
    def self.run(a); end
  end

  # Doc only.
  class N03
    # Old doc.
    def run; end
  end

  # Constant add.
  module N04
    # Stays.
    KEEP = 1
  end

  # Body change.
  class N05
    # Run.
    def run
      1
    end
  end

  # Private rename.
  class N06
    # Public.
    def pub; end

    private

    # Hidden.
    def secret; end
  end

  # Private to public.
  class N07
    # Run.
    def run; end
    private :run
  end

  # Alias add.
  class N08
    # Run.
    def run; end
  end

  # Reader add.
  class N09
    # Own.
    def own; end
  end

  # Reorder.
  class N10
    # First.
    def first; end

    # Second.
    def second; end
  end

  # Include add.
  class N11
    # Own.
    def own; end
  end

  # Ctor optional add.
  class N12
    # Init.
    def initialize(a); end
  end

  # Block add.
  class N13
    # Run.
    def run(a); end
  end

  # Splat add class method.
  class N14
    # Run.
    def self.run(a); end
  end

  # Block rename.
  class N15
    # Run.
    def run(&blk); end
  end

  # Nested add.
  class N16
    # Own.
    def own; end
  end

  # Singleton add.
  class N17
    # Own.
    def own; end
  end

  # Predicate add.
  class N18
    # Own.
    def own; end
  end

  # Operator add.
  class N19
    # Own.
    def own; end
  end

  # Positional rename class method.
  class N20
    # Run.
    def self.run(first, second); end
  end

  # Nested constant add.
  module N21
    # Inner.
    module Inner
      # Kept.
      KEPT = 1
    end
  end

  # Subclass add parent.
  class N22
    # Own.
    def own; end
  end

  # Protected add.
  class N23
    # Own.
    def own; end
  end

  # Move to parent.
  class N24 < OldParent
    # Moves.
    def moves; end
  end

  # Constant doc.
  module N25
    # Old.
    VALUE = 1
  end

  # Ctor keyword add.
  class N26
    # Init.
    def initialize(a:); end
  end

  # Lambda body.
  class N27
    # Callable.
    def call(x)
      x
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
