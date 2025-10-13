defmodule ToriiWeb.GatewayController do
  use ToriiWeb, :controller

  alias Torii.Gateway

  def mono_o_akeru(conn, _params) do
    with {:ok, %{body: body}} <- Gateway.open_front_gate() do
      json(conn, body)
    end
  end
end
