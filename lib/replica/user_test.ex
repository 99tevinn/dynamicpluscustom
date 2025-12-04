defmodule Replica.UserTest do
  use ExUnit.Case, async: true
  alias Replica.Repo
  alias Replica.User

  test "replica cannot see sandbox writes" do
    user = Repo.insert!(%User{name: "jane doe"})
    # This will raise Ecto.NoResultsError if replica uses a different connection
    assert_raise Ecto.NoResultsError, fn ->
      Replica.Repo.get!(User, user.id)
    end
  end

  test "query against a dynamic client DB" do
    credentials = [
      hostname: "localhost",
      username: "postgres",
      password: "postgres",
      database: "client_test_db"
    ]

    Replica.Repo.with_dynamic_repo(credentials, fn ->
      assert [] = Replica.Repo.all(User)
    end)
  end

end
