defmodule HologramSkeleton.Projects do
  use Hologram.Component
  use Hologram.DB

  alias Hologram.Auth
  alias HologramSkeleton.OtherPage
  alias HologramSkeleton.Project
  alias HologramSkeleton.User

  prop :current_user, User, from_context: {Hologram, :user}

  derived :projects, [Project], fn -> Project |> sort(name) end

  def template do
    ~HOLO"""
    <h1>Projects {@current_user.name} may read</h1>
    <ul>
      {%for project <- @projects}
        <li>
          {project.name}
          <button $click={:leave, project_id: project.id}>Leave</button>
          <button $click={:leave_and_navigate, project_id: project.id}>Leave and navigate</button>
        </li>
      {/for}
    </ul>
    """
  end

  def action(:leave, %{project_id: project_id}, component) do
    project = DB.read(Project, project_id)
    Auth.revoke_role(component.props.current_user, :member, project)
    component
  end

  def action(:leave_and_navigate, %{project_id: project_id}, component) do
    project = DB.read(Project, project_id)
    Auth.revoke_role(component.props.current_user, :member, project)
    put_page(component, OtherPage)
  end
end
