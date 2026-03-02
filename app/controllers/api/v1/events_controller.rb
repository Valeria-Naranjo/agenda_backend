class Api::V1::EventsController < ApplicationController
  before_action :authenticate_user!

  def index
    events = Event.where(user_id: current_user_id).order(date: :asc)
    render json: events, status: :ok
  end

  def create
    event = Event.new(event_params.merge(user_id: current_user_id))

    if event.save
      render json: event, status: :created
    else
      render json: { errors: event.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def show
    event = Event.find_by(id: params[:id], user_id: current_user_id)

    if event
      render json: event, status: :ok
    else
      render json: { error: 'Evento no encontrado' }, status: :not_found
    end
  end

  def update
    event = Event.find_by(id: params[:id], user_id: current_user_id)

    if event&.update(event_params)
      render json: event, status: :ok
    else
      render json: { errors: event&.errors&.full_messages || ['No encontrado'] }, status: :unprocessable_entity
    end
  end

  def destroy
    event = Event.find_by(id: params[:id], user_id: current_user_id)

    if event&.destroy
      render json: { message: 'Evento eliminado' }, status: :ok
    else
      render json: { error: 'Evento no encontrado' }, status: :not_found
    end
  end

  private

  def event_params
    params.require(:event).permit(:title, :description, :date, :reminder)
  end
end