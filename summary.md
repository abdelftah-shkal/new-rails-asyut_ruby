# Lab 4 - MVC Associations Summary

## Branch
- Created branch `lab_four_mvc` from `main`

## Scaffolding (One-to-Many: User 1:M Post)
- **User** scaffold — `users` table with `name` and `email` columns
- **Post** scaffold — `posts` table with `title`, `body`, `user_id` (FK to users), and `creator_id` (FK to users)

## Associations (One-to-Many)
### User 1:M Post (via `user_id`)
- `User has_many :posts`
- `Post belongs_to :user`

### Creator 1:M Post (via `creator_id`)
- `User has_many :created_posts` (class_name: "Post", foreign_key: :creator_id)
- `Post belongs_to :creator` (class_name: "User")

## Associations (Many-to-Many: Post M:M Editor)
Manually created join table **`edits`** (no `has_and_belongs_to_many`):
- Join model: `Edit` with `editor_id` (FK to users) and `post_id` (FK to posts)
- Unique index on `[editor_id, post_id]`
- `User has_many :edits` (as editor), `has_many :edited_posts, through: :edits`
- `Post has_many :edits`, `has_many :editors, through: :edits`

## Seed Data
- **Users**: Alice Johnson, Bob Smith, Charlie Brown
- **Posts**: 3 posts with different users/creators
- **Editors**: Multiple editor assignments via the `edits` join table

## Migrations
| File | Table |
|------|-------|
| `20250614110000_create_users.rb` | `users` |
| `20250614110001_create_posts.rb` | `posts` (with `user_id`, `creator_id`) |
| `20250614110002_create_edits.rb` | `edits` (join table for editors) |
