defmodule HologramSkeleton.User do
  use Hologram.Entity, user: true

  alias Hologram.Auth.RoleGrant

  attribute :name, :string

  relationship :grants, [RoleGrant], inverse: user

  allow :read
end
