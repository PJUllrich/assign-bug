defmodule BugWeb.Components.List do
  use BugWeb, :html

  def render_list(assigns) do
    messages = assigns.messages

    formatted_messages =
      Enum.map(messages, fn message -> "Formatted: #{message}" end) |> IO.inspect()

    assigns = assign(assigns, :formatted_messages, formatted_messages)

    ~H"""
    <div>
      <h2 class="font-medium text-xl">Original Messages</h2>
      <ul class="mb-8 ml-4">
        <li :for={message <- @messages}>
          {message}
        </li>
      </ul>
      <h2 class="font-medium text-xl">Formatted Messages</h2>
      <ul class="ml-4">
        <li :for={message <- @formatted_messages}>
          {message}
        </li>
      </ul>
    </div>
    """
  end
end
