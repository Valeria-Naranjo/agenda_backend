class ApplicationController < ActionController::API
  include JwtHelper

  private

 def current_user_id
  @current_user_id ||= begin
    header = request.headers['Authorization']
    Rails.logger.debug "=== AUTH HEADER: #{header}"
    
    token = header&.split(' ')&.last
    Rails.logger.debug "=== TOKEN: #{token&.first(50)}"
    
    return nil unless token

    payload = decode_token(token)
    Rails.logger.debug "=== PAYLOAD: #{payload}"
    
    payload['sub']
  rescue StandardError => e
    Rails.logger.debug "=== ERROR: #{e.message}"
    nil
  end
end

  def authenticate_user!
    unless current_user_id
      render json: { error: 'No autorizado. Por favor inicia sesión.' }, status: :unauthorized
    end
  end
end