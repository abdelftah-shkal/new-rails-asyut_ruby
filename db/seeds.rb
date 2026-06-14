# Create users (who will also serve as editors and creators)
user1 = User.find_or_create_by!(email: "alice@example.com") do |u|
  u.name = "Alice Johnson"
end

user2 = User.find_or_create_by!(email: "bob@example.com") do |u|
  u.name = "Bob Smith"
end

user3 = User.find_or_create_by!(email: "charlie@example.com") do |u|
  u.name = "Charlie Brown"
end

# Create posts for each user (One-to-Many: User 1:M Post)
post1 = Post.find_or_create_by!(title: "Getting Started with Rails") do |p|
  p.body = "Rails is a web application framework for Ruby. It includes everything needed to create database-backed web applications."
  p.user = user1
  p.creator = user2
end

post2 = Post.find_or_create_by!(title: "Understanding MVC Architecture") do |p|
  p.body = "Model-View-Controller (MVC) is a design pattern that separates an application into three main logical components."
  p.user = user2
  p.creator = user1
end

post3 = Post.find_or_create_by!(title: "Active Record Associations Guide") do |p|
  p.body = "Active Record associations make it easy to define and work with relationships between models."
  p.user = user1
  p.creator = user3
end

# Create editor associations (Many-to-Many: Post M:M Editor via Edits join table)
Edit.find_or_create_by!(editor: user2, post: post1)
Edit.find_or_create_by!(editor: user3, post: post1)
Edit.find_or_create_by!(editor: user1, post: post2)
Edit.find_or_create_by!(editor: user3, post: post2)
Edit.find_or_create_by!(editor: user2, post: post3)
