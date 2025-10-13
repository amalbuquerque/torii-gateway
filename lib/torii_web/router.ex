defmodule ToriiWeb.Router do
  use ToriiWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", ToriiWeb do
    pipe_through :api

    get "/ping", GatewayController, :ping
    get "/mono_o_akeru", GatewayController, :mono_o_akeru
  end

  # Enable LiveDashboard in development
  if Application.compile_env(:torii, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through [:fetch_session, :protect_from_forgery]

      live_dashboard "/dashboard", metrics: ToriiWeb.Telemetry
    end
  end
end
