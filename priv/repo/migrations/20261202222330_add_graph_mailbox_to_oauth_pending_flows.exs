defmodule Tymeslot.Repo.Migrations.AddGraphMailboxToOauthPendingFlows do
  @moduledoc """
  Adds `graph_mailbox` to `oauth_pending_flows`: the Outlook delegation target
  the flow was started for, an optional form input sent with the connect
  request. The callback reads it back when the flow is consumed, so the
  mailbox is stored against the integration without travelling through the
  browser (which could change it or sign in another account).
  """

  use Ecto.Migration

  def change do
    alter table(:oauth_pending_flows) do
      add :graph_mailbox, :string
    end
  end
end
