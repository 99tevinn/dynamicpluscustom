defmodule Replica.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ReplicaWeb.Telemetry,
      Replica.Repo,
      Replica1.Repo,
      Replica2.Repo,
      Replica3.Repo,
      Replica4.Repo,
      {DNSCluster, query: Application.get_env(:replica, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Replica.PubSub},
      # Start a worker by calling: Replica.Worker.start_link(arg)
      # {Replica.Worker, arg},
      # Start to serve requests, typically the last entry
      ReplicaWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Replica.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ReplicaWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
