defmodule HologramSkeleton.HomePage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.User

  route "/"

  layout HologramSkeleton.DefaultLayout

  derived :users, [User], fn -> User |> sort(name) end

  def template do
    ~HOLO"""
    {%if ready?(:users)}
      <p>{length(@users)} users</p>
    {/if}
    """
  end
end
