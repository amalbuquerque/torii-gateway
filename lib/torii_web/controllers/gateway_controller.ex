defmodule ToriiWeb.GatewayController do
  use ToriiWeb, :controller

  alias Torii.Gateway

  plug ToriiWeb.Plugs.Notifier

  def ping(conn, _params) do
    json(conn, "ok")
  end

  def mono_o_akeru(conn, _params) do
    with {:ok, %{body: body}} <- Gateway.open_front_gate() do
      json(conn, body)
    end
  end
end
