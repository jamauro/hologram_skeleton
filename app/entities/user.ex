defmodule HologramSkeleton.User do
  use Hologram.Entity, user: true

  attribute :name, :string

  allow :read
end
