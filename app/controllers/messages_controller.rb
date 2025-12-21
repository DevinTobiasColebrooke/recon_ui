class MessagesController < ApplicationController
  def create
    @conversation = Conversation.find(params[:conversation_id])
    user_content = params[:content]

    # 1. Save User Message
    @conversation.messages.create!(role: "user", content: user_content)

    # 2. Get recent history (limit context window)
    history = @conversation.messages.where.not(id: nil).order(:created_at).limit(20)

    # 3. Call the API App (Recon API)
    # Note: In a real production app, this should be in a Background Job (ActiveJob)
    # to avoid timeout issues, but for local dev, calling inline is fine.
    result = ReconApiClient.ask(user_content, history)

    # 4. Save Response
    content = result[:report] || result[:error] || "No response."
    logs = result[:logs] || []

    @conversation.messages.create!(role: "assistant", content: content, metadata: { logs: logs })

    head :ok
  end
end
