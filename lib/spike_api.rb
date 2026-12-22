# frozen_string_literal: true

# Spike fixture that exercises every kind of public API change.
module SpikeApi
  # Greets.
  module Greeter
    # Says hello.
    def hello; end
  end

  # Walks.
  module Walker
    # Walks.
    def walk; end
  end

  # Class-level tools.
  module ClassTools
    # A tool.
    def tool; end
  end

  # Base plant.
  class Plant
    # Grows.
    def grow; end
  end

  # Base animal.
  class Animal
    # Breathes.
    def breathe; end
  end

  # Add method.
  class AddMethod
    # One.
    def one; end

    # Two.
    def two; end
  end

  # Added class.
  class AddedClass
    # Runs.
    def run; end
  end

  # Added module.
  module AddedModule
    # Runs.
    def run; end
  end

  # Constant host.
  module ConstHost
    # Stays.
    STAYS = 1
    # Added.
    ADDED = 2
  end

  # Accessor add.
  class AddAccessor
    # Kept.
    attr_accessor :kept
    # Added.
    attr_accessor :fresh
  end

  # Opt positional add.
  class AddOptPos
    # Run.
    def run(a, b = 1); end
  end

  # Opt keyword add.
  class AddOptKw
    # Run.
    def run(a, flag: true); end
  end

  # Splat add.
  class AddSplat
    # Run.
    def run(a, *rest); end
  end

  # Double splat add.
  class AddDsplat
    # Run.
    def run(a, **opts); end
  end

  # Block add.
  class AddBlock
    # Run.
    def run(a, &blk); end
  end

  # Required to optional.
  class ReqToOpt
    # Run.
    def run(a, b = 1); end
  end

  # Doc change that is longer now.
  class DocOnly
    # New doc that explains the method in more words.
    def run; end
  end

  # Deprecate.
  class Deprecate
    # Run.
    #
    # Deprecated: use something else.
    def run; end
  end

  # Alias add.
  class AliasAdd
    # Run.
    def run; end
    alias go run
  end

  # Private to public.
  class PrivToPub
    # Run.
    def run; end
  end

  # Move up parent.
  class MvParent
    # Other.
    def other; end

    # Moves up.
    def moves; end
  end

  # Move up child.
  class MvChild < MvParent
  end

  # Move to mixin.
  module MvMixin
    # Other.
    def other; end

    # Moves.
    def moves; end
  end

  # Move to mixin host.
  class MvHost
    include MvMixin
  end

  # Redeclare.
  class Redeclare
    # Run.
    def run; end
    public :run
  end

  # Body change.
  class BodyChange
    # Run.
    def run
      value = 1
      value + 1
    end
  end

  # Reorder.
  class Reorder
    # Second.
    def second; end

    # First.
    def first; end
  end

  # Private rename.
  class PrivRename
    # Public.
    def pub; end

    private

    # Hidden.
    def hidden; end
  end

  # Positional rename.
  class PosRename
    # Run.
    def run(one, two); end
  end

  # Block rename.
  class BlockRename
    # Run.
    def run(a, &blk); end
  end

  # Include add.
  class IncludeAdd
    # Own.
    def own; end
  end

  # Extend add.
  class ExtendAdd
    # Own.
    def own; end
  end

  # Gain optional.
  class GainOptional
    # Run.
    def run(a); end
  end

  # Keyword required to opts.
  class KwReqToOpts
    # Run.
    def run(a, flag:); end
  end

  # Relax.
  class Relax
    # Run.
    def run(a, b); end
  end

  # Private add.
  class PrivAdd
    # Public.
    def pub; end
  end

  # Protected add.
  class ProtAdd
    # Public.
    def pub; end
  end

  # Private constant value.
  class PrivConst
    # Hidden.
    HIDDEN = 1
    private_constant :HIDDEN
  end

  # Nested add.
  class NestedAdd
    # Own.
    def own; end
  end

  # Struct add.
  StructAdd = Struct.new(:x, :y)

  # Constant reorder.
  module ConstReorder
    # One.
    ONE = 1
    # Two.
    TWO = 2
  end

  # Keyword reorder.
  class KwReorder
    # Run.
    def run(a, one: 1, two: 2); end
  end

  # Reader to def.
  class ReaderToDef
    # Value.
    attr_reader :value
  end

  # Explicit object.
  class ExplicitObject
    # Run.
    def run; end
  end

  # Comparable add.
  class ComparableAdd
    # Compare.
    def <=>(other); end
  end

  # Class method add.
  class ClassMethodAdd
    # Own.
    def self.own; end
  end

  # Module function add.
  module ModFnAdd
    # Own.
    def self.own; end
  end

  # Alias method add.
  class AliasMethodAdd
    # Run.
    def run; end
  end

  # Default value.
  class DefaultValue
    # Run.
    def run(a = 1); end
  end

  # Constant value.
  module ConstValue
    # Mode.
    MODE = 'one'
  end

  # Doc added to yield.
  class YieldDoc
    # Run.
    def run; end
  end

  # Includes and extends.
  class IncExt
    include Walker
    extend ClassTools
    # Own.
    def own; end
  end

  # Composed module.
  module Composed
    include Greeter
    # Own.
    def composed; end
  end

  # Dog.
  class Dog < Animal
    # Barks.
    def bark; end
  end

  # Positional to keyword.
  class PosToKw
    # Run.
    def run(a, b); end
  end

  # Keyword to positional.
  class KwToPos
    # Run.
    def run(a, b:); end
  end

  # Splat to double splat.
  class SplatToDsplat
    # Run.
    def run(*args); end
  end

  # Accessor to writer.
  class AccToWriter
    # Value.
    attr_accessor :value
  end

  # Protected to private.
  class ProtToPriv
    # Own.
    def own; end

    protected

    # Guarded.
    def guarded; end
  end

  # Class method rename.
  class ClassMethodRename
    # Old.
    def self.old; end
  end

  # Cat.
  class Cat < Animal
    # Meows.
    def meow; end
  end

  # Constructor optional.
  class CtorOptRemoved
    # Creates.
    def initialize(a, b = 1); end
  end

  # Splat to named.
  class SplatToNamed
    # Create.
    def self.create(*args); end
  end

  # Optional removed.
  class OptParamRemoved
    # Run.
    def run(a, b = 1, c = 2); end
  end

  # Keyword rename on class method.
  class KwRenameClass
    # Build.
    def self.build(a, mode: 1); end
  end

  # Multi attr.
  class MultiAttrDrop
    # Attributes.
    attr_accessor :a, :b
  end

  # Predicate rename.
  class PredicateRename
    # Ready.
    def ready?; end
  end

  # Constant rename.
  module ConstRename
    # Old.
    FOO = 1
  end

  # Singleton attr.
  class SingletonAttr
    class << self
      # Config.
      attr_reader :cfg
    end
  end

  # Struct reorder.
  StructReorder = Struct.new(:x, :y)

  # Private def.
  class PrivateDef
    # Run.
    def run; end
  end

  # Private new.
  class PrivateNew
    # Run.
    def run; end
  end

  # Operator removed.
  class OpRemoved
    # Equality.
    def ==(other); end
  end

  # Operator param.
  class OpParam
    # Plus.
    def +(other); end
  end

  # Module function removed.
  module ModFnRemoved
    module_function

    # Helper.
    def helper; end
  end

  # Nested module constant.
  module NestedConstHost
    # Inner module.
    module Inner
      # Gone later.
      GONE = 1
      # Stays.
      KEPT = 2
    end
  end

  # Comparable removed.
  class ComparableRemoved
    include Comparable
    # Compare.
    def <=>(other); end
  end

  # Attr rename.
  class AttrRename
    # Old.
    attr_reader :old
  end

  # Kw required add on class method.
  class KwReqClass
    # Build.
    def self.build(a); end
  end

  # Class to module.
  class ToModule
    # Run.
    def run; end
  end

  # Const in class removed.
  class ConstGone
    # Gone.
    LIMIT = 5
    # Own.
    def own; end
  end
end
