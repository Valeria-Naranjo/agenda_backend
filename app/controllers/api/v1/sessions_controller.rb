class Api::V1::SessionsController < ApplicationController
  def create
    user = User.find_by(email: params[:email]&.downcase&.strip)

    if user&.authenticate(params[:password])
      token = encode_token({ user_id: user.id })
      render json: {
        message: 'Sesión iniciada exitosamente',
        token: token,
        user: { id: user.id, email: user.email }
      }, status: :ok
    else
      render json: { error: 'Email o contraseña incorrectos' }, status: :unauthorized
    end
  end

  def destroy
    render json: { message: 'Sesión cerrada' }, status: :ok
  end
end