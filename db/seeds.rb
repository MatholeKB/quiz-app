
User.find_or_create_by!(email: "admin@mathole.com") do |u|
    u.name = "Quiz Admin"
    u.role = "admin"
    u.password = "changeme123"
    u.first_login = false
        #I will update this when I want to test the first login flow

end