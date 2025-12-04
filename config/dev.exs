import Config

config :replica, Replica.Repo,
  username: "postgres",
  password: "postgres",
  hostname: "localhost",
  database: "client_test_db",
  stacktrace: true,
  show_sensitive_data_on_connection_error: true,
  pool_size: 10

for repo <- [Replica1.Repo, Replica2.Repo, Replica3.Repo, Replica4.Repo] do
  config :replica, repo,
    username: "postgres",
    password: "postgres",
    hostname: "localhost",
    database: "replica_dev",
    stacktrace: true,
    show_sensitive_data_on_connection_error: true,
    pool_size: 10
end

config :replica, ReplicaWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: String.to_integer(System.get_env("PORT") || "4000")],
  check_origin: false,
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "replace_this_with_a_real_secret_key",
  watchers: [
    esbuild: {Esbuild, :install_and_run, [:replica, ~w(--sourcemap=inline --watch)]},
    tailwind: {Tailwind, :install_and_run, [:replica, ~w(--watch)]}
  ],
  live_reload: [
    patterns: [
      ~r"priv/static/.*(js|css|png|jpeg|jpg|gif|svg)$",
      ~r"priv/gettext/.*(po)$",
      ~r"lib/replica_web/(controllers|live|components|router)/.*(ex|heex)$"
    ]
  ]

config :logger, :console, format: "[$level] $message\n"

config :replica, Replica.Mailer, adapter: Swoosh.Adapters.Local
config :swoosh, :api_client, false
