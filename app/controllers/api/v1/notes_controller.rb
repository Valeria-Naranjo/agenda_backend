class Api::V1::NotesController < ApplicationController
  before_action :authenticate_user!

  def index
    notes = Note.where(user_id: current_user_id).order(created_at: :desc)
    render json: notes, status: :ok
  end

  def create
    note = Note.new(note_params.merge(user_id: current_user_id))

    if note.save
      render json: note, status: :created
    else
      render json: { errors: note.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    note = Note.find_by(id: params[:id], user_id: current_user_id)

    if note&.destroy
      render json: { message: 'Nota eliminada' }, status: :ok
    else
      render json: { error: 'Nota no encontrada' }, status: :not_found
    end
  end

  private

  def note_params
    params.require(:note).permit(:title, :content, :reminder)
  end
end