defmodule Tymeslot.Repo.Migrations.AddGraphMailboxToCalendarIntegrations do
  @moduledoc """
  Adds `graph_mailbox` to `calendar_integrations`: the mailbox of the
  integration for OAuth providers that address another mailbox than the
  signed-in user's.

  Nil, the default, keeps every existing integration (and a plain Outlook
  connect) on the signed-in user's mailbox: Graph's `/me/...` resources. Set,
  an Outlook integration instead reads a shared mailbox the signed-in user is
  delegated access to through `/users/{mailbox}/...` — same shapes and
  behaviours, same `Calendars.ReadWrite` grant, no extra Graph permission.
  """

  use Ecto.Migration

  def change do
    alter table(:calendar_integrations) do
      add :graph_mailbox, :string
    end
  end
end
