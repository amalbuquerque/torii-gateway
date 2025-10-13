defmodule Torii.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ToriiWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:torii, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Torii.PubSub},
      # Start a worker by calling: Torii.Worker.start_link(arg)
      # {Torii.Worker, arg},
      # Start to serve requests, typically the last entry
      ToriiWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Torii.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ToriiWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
