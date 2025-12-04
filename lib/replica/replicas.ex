defmodule Replica.Replicas do
  @replicas [
    Replica1.Repo,
    Replica2.Repo,
    Replica3.Repo,
    Replica4.Repo
  ]

  for repo <- @replicas do
    default_dynamic_repo =
      if Mix.env() == :test do
        Replica.Repo
      else
        repo
      end

    defmodule repo do
      use Ecto.Repo,
        otp_app: :replica,
        adapter: Ecto.Adapters.Postgres,
        read_only: true,
        dynamic_repo: default_dynamic_repo
    end
  end
end
