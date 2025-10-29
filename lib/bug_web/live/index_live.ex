defmodule BugWeb.IndexLive do
  use BugWeb, :live_view

  @impl Phoenix.LiveView
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="mx-auto">
        <BugWeb.Components.List.render_list messages={@messages} />
        <button phx-click="add_message" class="mt-4">Add message</button>
      </div>
    </Layouts.app>
    """
  end

  @impl Phoenix.LiveView
  def mount(_params, _session, socket) do
    {:ok, assign(socket, :messages, ["Hello world!"])}
  end

  @impl Phoenix.LiveView
  def handle_event("add_message", _params, socket) do
    {:noreply, update(socket, :messages, fn messages -> ["New message" | messages] end)}
  end
end
