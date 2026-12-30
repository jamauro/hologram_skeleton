defmodule HologramSkeleton.HomePage do
  use Hologram.Page
  use Hologram.DB

  alias HologramSkeleton.Projects
  alias HologramSkeleton.User

  route "/"

  layout HologramSkeleton.DefaultLayout

  middleware :log_in

  def template do
    ~HOLO"""
    <Projects cid="projects" />
    """
  end

  def log_in(server, _opts) do
    user = User |> filter(name == "Ann") |> one() |> DB.read()
    put_user_id(server, user.id)
  end
end
