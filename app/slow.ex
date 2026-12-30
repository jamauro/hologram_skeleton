defmodule HologramSkeleton.Slow do
  use Hologram.Component

  def init(_props, component, _server) do
    Process.sleep(300)
    component
  end

  def template do
    ~HOLO"""
    """
  end
end
