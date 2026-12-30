defmodule HologramSkeleton.OtherPage do
  use Hologram.Page

  alias HologramSkeleton.Projects
  alias HologramSkeleton.Slow

  route "/other"

  layout HologramSkeleton.DefaultLayout

  def template do
    ~HOLO"""
    <Projects cid="projects" />
    <Slow cid="slow" />
    """
  end
end
