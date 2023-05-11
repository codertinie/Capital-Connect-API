require 'rubygems'
require 'twilio-ruby'

account_sid = 'ACe3f282a7159871c24cb5de6884f53f51'
auth_token = '0c2fe8b4d71296aae0180cee1b9d0ac7'
@client = Twilio::REST::Client.new(account_sid, auth_token)

message = @client.messages.create(
  body: 'Your appointment is coming up on July 21 at 3PM',
  from: 'whatsapp:+14155238886',
  to: 'whatsapp:+254777318619'
)

puts message.sid