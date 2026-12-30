defmodule HologramSkeleton.Project do
  use Hologram.Entity

  attribute :name, :string

  role :member

  allow :read, to: :member
end
