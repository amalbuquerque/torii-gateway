defmodule Torii.Gateway do
  @moduledoc """
  Handles gateway control operations.
  """

  @front_gate_shelly "192.168.68.66"

  @doc """
  Opens the front gate by sending a command to the gate controller.
  """
  def open_front_gate do
    Req.get("http://#{@front_gate_shelly}/rpc/switch.set?id=0&on=true")
  end
end
