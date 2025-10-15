defmodule ToriiWeb.Plugs.Notifier do
  @behaviour Plug

  import Plug.Conn
  require Logger

  @impl true
  def init(_), do: []

  @impl true
  def call(conn, _state) do
    register_before_send(conn, fn conn ->
      notify(conn)

      conn
    end)
  end

  defp notify(conn) do
    if group_id = telegram_group_id() do
      message = """
      🚀 Replied with *#{conn.status}* to `#{conn.method} #{conn.request_path}`
      """

      Nadia.send_message(group_id, message, parse_mode: :markdown)
    end
  end

  defp telegram_group_id do
    if group_id = System.get_env("TELEGRAM_GROUP_ID") do
      {group_id, ""} = Integer.parse(group_id)

      group_id
    end
  end
end
