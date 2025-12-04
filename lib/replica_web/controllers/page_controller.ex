defmodule ReplicaWeb.PageController do
  use ReplicaWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
