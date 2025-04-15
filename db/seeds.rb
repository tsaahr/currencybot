User.find_or_create_by!(email: "lithierry@hotmail.com") do |user|
  user.password = "123456"
  user.numero_whatsapp = "+555391799058"
end
