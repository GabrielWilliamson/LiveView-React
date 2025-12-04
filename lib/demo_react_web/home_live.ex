defmodule DemoReactWeb.TestLive do
  use DemoReactWeb, :live_view

  def mount(_params, _session, socket) do
    if connected?(socket) do
      send(self(), :tick)
    end

    {:ok, socket}
  end

  def handle_event("say_hello", _, socket) do
    {:noreply,
     socket
     |> put_flash(:info, "Hello Word! from live view")}
  end

  def handle_event("get_orders", _, socket) do
    order = %{code: "Az3", client: "John Doe"}
    {:reply, order, socket}
  end

  def handle_info(:tick, socket) do
    Process.send_after(self(), :tick, 1000)

    random = :rand.uniform(100)

    {
      :noreply,
      socket
      |> push_event("random:update", %{value: random})
    }
  end

  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div
        id="demo"
        phx-hook="HomeHook"
        phx-update="ignore"
        class="container flex justify-center items-center mx-auto"
      >
        <div id="root"></div>
      </div>
    </Layouts.app>
    """
  end
end
