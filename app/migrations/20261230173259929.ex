defmodule HologramSkeleton.Migrations.V20261230173259929 do
  @moduledoc false

  use Hologram.Migration

  create_entity_type HologramSkeleton.Project do
    add_attribute :name, :string
    add_role :member
  end

  create_entity_type HologramSkeleton.User do
    add_attribute :name, :string
  end

  set_user_entity_type HologramSkeleton.User
end
