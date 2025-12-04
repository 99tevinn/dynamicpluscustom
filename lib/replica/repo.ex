defmodule Replica.Repo do
  use Ecto.Repo,
    otp_app: :replica,
    adapter: Ecto.Adapters.Postgres

  @doc """
  Run a callback inside a dynamically started repo connection.

  Example:
      credentials = [
        hostname: "client.example.com",
        username: "postgres",
        password: "secret",
        database: "client_db"
      ]

      Replica.Repo.with_dynamic_repo(credentials, fn ->
        Replica.Repo.all(User)
      end)
  """

  def with_dynamic_repo(credentials, callback) do
    default = get_dynamic_repo()
    start_opts = [name: nil, pool_size: 1] ++ credentials
    {:ok, repo} = Replica.Repo.start_link(start_opts)

    try do
      put_dynamic_repo(repo)
      callback.()
    after
      put_dynamic_repo(default)
      Supervisor.stop(repo)
    end
  end
end
