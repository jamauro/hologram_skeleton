use Hologram.DB

alias Hologram.Auth
alias HologramSkeleton.Project
alias HologramSkeleton.User

user = %{name: "Ann"} |> User.new() |> DB.create!()

for name <- ["A", "B", "C"] do
  project = %{name: name} |> Project.new() |> DB.create!()
  Auth.grant_role(user, :member, project, trust: true)
end
