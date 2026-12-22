# frozen_string_literal: true

# Third spike fixture for the v22 round.
module Spike3
  # Mixin with a helper.
  module Mixin3
    # Helper that stays.
    def keep_m; end

  end

  # Lone mixin.
  module Lone3
    # Kept.
    def keep_m; end

    # Goes.
    def helper_m; end
  end

  # Parent for new subclasses.
  class Parent3
    # Parent method.
    def parent3; end
  end

  # Non-breaking subject.
  class Widgets
    # Render.
    def render(a); end

    # Fetch.
    def fetch(id); end

    # Build.
    def build(a, b); end

    # Find.
    def find(name:); end

    # Send to.
    def send_to(target); end

    # Each item.
    def each_item(a); end

    # Options.
    def opts(a); end

    # Create.
    def self.create(a); end

    # Create many.
    def self.create_many(a, b); end

    # Stays constant.
    STAYS = 1

    # Body change.
    def compute
      1
    end

    # Old description.
    def describe; end

    # Shared.
    def shared; end
    protected :shared

    # Helper.
    def helper; end
    private :helper

    # Private rename.
    def hidden_old; end
    private :hidden_old

    # First.
    def first3; end

    # Second.
    def second3; end

    # Third.
    def third3; end
  end

  # Class that gains a mixin.
  class Gizmo
    # Own.
    def own3; end
  end

  # Breaking subject.
  class Svc
    # Legacy.
    def legacy; end

    # Legacy class method.
    def self.legacy_cm; end

    # Run.
    def run3(a); end

    # Sync.
    def sync(a, b = 1); end

    # Configure.
    def conf(flag: true); end

    # Mode.
    def mode(m: 1); end

    # Many.
    def many(a, *rest); end

    # Flexible.
    def flex(a, **opts); end

    # Old limit.
    OLD_LIMIT = 10

    # Kept limit.
    NEW_LIMIT = 20

    # Helper class.
    class Helper
      # Go.
      def go; end
    end

    # Read only.
    attr_reader :readonly_attr

    # Kept attr.
    attr_reader :kept_attr

    # Public to private.
    def pubpriv; end

    # Save.
    def save!; end

    # Original.
    def orig3; end

    # Alias for orig.
    alias_method :old_alias3, :orig3

    # Build.
    def self.build3(a); end

    # Singleton block.
    class << self
      # Singleton gone.
      def single_gone; end

      # Singleton kept.
      def single_kept; end
    end
  end

  # Class to be removed.
  class Svc3Gone
    # Run.
    def run; end
  end

  # Module to be removed.
  module Svc3Mod
    # Run.
    def run; end
  end

  # Class to be renamed.
  class OldName3
    # Run.
    def run; end
  end
end
