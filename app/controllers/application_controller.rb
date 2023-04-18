class ApplicationController < ActionController::API

  def encode_token(payload)
    JWT.encode(payload, 'secret')
  end

  def auth_header
    #{ 'Authorization': 'Bearer <token>'}
    request.headers['Authorization']
  end

  def decode_token(token)
    if auth_header
      token = auth_header.split(' ')[1]
      # headers: { 'Authorization': 'Bearer <token>'}
      begin
        JWT.decode(token, 'secret', true, algorithm: 'HS256')
      rescue JWT::DecodeError
        nil #instead of crashing our server we return nil and keep tracking along
      end
    end
  end

  
end
