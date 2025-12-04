defmodule DemoReact.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      DemoReactWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:demo_react, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: DemoReact.PubSub},
      # Start a worker by calling: DemoReact.Worker.start_link(arg)
      # {DemoReact.Worker, arg},
      # Start to serve requests, typically the last entry
      DemoReactWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: DemoReact.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    DemoReactWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
