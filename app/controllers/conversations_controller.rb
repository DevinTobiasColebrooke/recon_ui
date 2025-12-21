class ConversationsController < ApplicationController
  def index
    @conversations = Conversation.order(updated_at: :desc)
    @conversation = Conversation.new
  end

  def create
    @conversation = Conversation.create
    redirect_to conversation_path(@conversation)
  end

  def show
    @conversation = Conversation.find(params[:id])
    @messages = @conversation.messages.order(:created_at)
  end

  def destroy
    Conversation.find(params[:id]).destroy
    redirect_to conversations_path
  end
end
