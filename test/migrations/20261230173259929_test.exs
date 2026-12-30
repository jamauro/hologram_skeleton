defmodule HologramSkeleton.Migrations.V20261230173259929Test do
  use Hologram.Test.MigrationCase, migration: HologramSkeleton.Migrations.V20261230173259929

  # Each test gives a row with the fields it needs and compares what comes back. See
  # Hologram.Test.MigrationCase for the shape of a row and what raises.
  #
  # What the migration does to a row, given as the model had it before the migration:
  #
  #     assert up(HologramSkeleton.Project, %{...}) == %{...}
  #
  # What a tab opened before the deploy gets for a row the migration left, given as the model has
  # it after the migration:
  #
  #     assert down(HologramSkeleton.Project, %{...}) == %{...}
  #
  # For a migration that should keep everything, like a rename, a round trip, the two composed:
  #
  #     row = %{...}
  #
  #     assert up(HologramSkeleton.Project, down(HologramSkeleton.Project, row)) == row
end
