# Bug Hopper 🐞

A modern issue tracking system built with Rails 8, designed for team collaboration and efficient bug management.

![Rails](https://img.shields.io/badge/Rails-8.0-red.svg)
![Ruby](https://img.shields.io/badge/Ruby-3.3.4-red.svg)
![License](https://img.shields.io/badge/License-MIT-blue.svg)

## 📋 Overview

Bug Hopper is a full-featured issue tracking application that demonstrates modern Rails development practices. It includes authentication, file uploads, advanced search capabilities, and real-time notifications - everything needed for effective team collaboration.

## ✨ Features

### Core Functionality
- **Issue Management**: Create, edit, and track issues with customizable status and priority
- **Label System**: Organize issues with multiple labels for flexible categorization
- **Comment System**: Collaborate through threaded comments with user avatars and timestamps
- **Advanced Search**: Filter issues by title, status, priority, and labels using Ransack
- **Image Uploads**: Attach multiple images to issues using Active Storage
- **Email Notifications**: Automatic notifications when comments are added

### User Experience
- **Authentication**: Secure user management with Devise
- **Responsive UI**: Clean, modern interface with visual status badges
- **Real-time Updates**: Powered by Hotwire (Turbo + Stimulus)
- **Navigation**: Intuitive menu with quick access to all features

## 🚀 Tech Stack

- **Framework**: Ruby on Rails 8.0.3
- **Ruby Version**: 3.3.4
- **Database**: SQLite (development), configurable for production
- **Frontend**: Hotwire (Turbo + Stimulus)
- **Authentication**: Devise
- **Search**: Ransack
- **File Storage**: Active Storage
- **Deployment**: Kamal with Docker support
- **Email Preview**: Letter Opener Web (development)

## 📦 Installation

### Prerequisites
- Ruby 3.3.4
- Rails 8.0+
- SQLite3 (or your preferred database)

### Setup

1. **Clone the repository**
```bash
git clone https://github.com/atsushi196323/bug_hopper.git
cd bug_hopper
```

2. **Install dependencies**
```bash
bundle install
```

3. **Setup database**
```bash
bin/rails db:create db:migrate
```

4. **Optional: Load sample data**
```bash
bin/rails db:seed
```

5. **Start the server**
```bash
bin/rails server
```

6. **Visit the application**
```
http://localhost:3000
```

## 🎯 Usage

### Getting Started

1. **Sign Up**: Create a new account at `/users/sign_up`
2. **Create Labels**: Navigate to Labels to create categories for your issues
3. **Create Issue**: Click "New Issue" and fill in the details
4. **Search & Filter**: Use the search bar to find specific issues
5. **Collaborate**: Add comments to issues and get email notifications

### Email Development

View emails in development at:
```
http://localhost:3000/letter_opener
```

## 🏗️ Architecture

### Models
- **User**: Handles authentication and user management
- **Issue**: Core model with status (open/in_progress/done) and priority (low/medium/high)
- **Label**: Flexible categorization system
- **Comment**: Discussion threads with email notifications
- **IssueLabel**: Join table for many-to-many relationship

### Key Design Patterns
- RESTful routing
- Enum for state management
- Many-to-many associations with `has_many :through`
- Helper methods for UI components (badges, pills)
- Strong Parameters for security

## 🔧 Configuration

### Environment Variables
```bash
# .env.example
RAILS_MASTER_KEY=your_master_key
DATABASE_URL=your_database_url
```

### Deployment (Kamal)
```bash
# Setup servers in config/deploy.yml
kamal setup
kamal deploy
```

## 🧪 Testing

```bash
# Run tests (when implemented)
bin/rails test
# or
bundle exec rspec
```

## 🛣️ Roadmap

- [ ] Add RSpec test suite
- [ ] Implement user assignment for issues
- [ ] Add dashboard with statistics
- [ ] REST API for mobile apps
- [ ] Real-time notifications with Action Cable
- [ ] Milestone/Sprint management
- [ ] Export functionality (CSV, PDF)

## 📝 Development Notes

### Why This Stack?
- **Rails 8**: Latest features and performance improvements
- **Hotwire**: Modern UX without heavy JavaScript
- **Kamal**: Simplified deployment to any server
- **Ransack**: Powerful search without custom SQL

### Code Quality
- Security-first approach (authentication required, strong parameters)
- DRY principles with helpers and partials
- Semantic HTML and accessible UI
- Inline styles for rapid prototyping (ready for CSS framework)

## 🤝 Contributing

This is a portfolio project, but suggestions and feedback are welcome!

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is open source and available under the [MIT License](LICENSE).

## 👤 Author

**Name**
- GitHub: [username](https://github.com/atsushi196323)

## 🙏 Acknowledgments

- Built with [Ruby on Rails](https://rubyonrails.org/)
- UI inspired by GitHub Issues and Linear
- Deployed with [Kamal](https://kamal-deploy.org/)

---

**Built with ❤️ using Rails 8 and modern web technologies**
