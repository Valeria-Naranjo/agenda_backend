module JwtHelper
  def decode_token(token)
    # Decodificamos sin verificar firma (el token viene de Supabase directamente)
    decoded = JWT.decode(token, nil, false)
    decoded[0]
  rescue JWT::DecodeError => e
    raise StandardError, "Token inválido: #{e.message}"
  end
end