# MLX InfoChat

A modern monorepo containing a Django REST Framework backend and Next.js frontend application.

## Project Structure

```
mlx-infochat/
├── server/              # Django 5 + DRF backend
│   ├── config/          # Django project configuration
│   ├── requirements.txt # Python dependencies
│   └── env.example      # Environment variables template
├── web/                 # Next.js 14 frontend
│   ├── src/             # Source code
│   ├── package.json     # Node.js dependencies
│   └── tailwind.config.ts
├── Makefile            # Build and run commands
└── README.md
```

## Features

### Backend (Django + DRF)
- **Django 5** with Django REST Framework
- **CORS** configured for `http://localhost:3000`
- **Database**: SQLite (default) with PostgreSQL support
- **Email**: Office 365 SMTP configuration
- **Environment**: `.env` file support with `python-dotenv`
- **API**: RESTful endpoints with DRF router
- **Admin**: Django admin interface

### Frontend (Next.js)
- **Next.js 14** with App Router
- **TypeScript** for type safety
- **Tailwind CSS** for styling
- **Modern UI** with responsive design
- **ESLint** for code quality

## Prerequisites

- **Python 3.8+**
- **Node.js 18+** and npm
- **pip** for Python package management

## Quick Start

### 1. Clone and Setup

```bash
git clone <repository-url>
cd mlx-infochat
```

### 2. Set Up Virtual Environment (Recommended)

```bash
# Create and activate virtual environment
python3 -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 3. Install Dependencies

```bash
# Install all dependencies
make install

# Or install individually:
make install-server  # Install Python dependencies
make install-web     # Install Node.js dependencies
```

### 4. Environment Configuration

```bash
# Copy and configure environment file
cp server/env.example server/.env

# Edit the .env file with your settings
nano server/.env
```

### 5. Run the Applications

```bash
# Start both servers concurrently
make dev

# Or run individually:
make run-api  # Django server on http://localhost:8000
make run-web  # Next.js app on http://localhost:3000
```

## Development

### Available Commands

| Command | Description |
|---------|-------------|
| `make install` | Install all dependencies |
| `make install-server` | Install Python dependencies only |
| `make install-web` | Install Node.js dependencies only |
| `make run-api` | Start Django development server |
| `make run-web` | Start Next.js development server |
| `make dev` | Start both servers concurrently |
| `make help` | Show available commands |

### Django Backend

The Django backend includes:

- **API Endpoints**: Available at `http://localhost:8000/api/`
- **Admin Interface**: Available at `http://localhost:8000/admin/`
- **API Authentication**: Session and Token authentication
- **CORS**: Configured for frontend at `localhost:3000`

#### Database Setup

```bash
cd server

# Run migrations
python manage.py migrate

# Create superuser (optional)
python manage.py createsuperuser
```

#### Adding New Apps

```bash
cd server
python manage.py startapp your_app_name
```

Remember to add your new app to `INSTALLED_APPS` in `config/settings.py`.

### Next.js Frontend

The frontend is a modern Next.js application with:

- **App Router**: Using the new App Router architecture
- **TypeScript**: Full type safety
- **Tailwind CSS**: Utility-first CSS framework
- **Responsive Design**: Mobile-first approach

#### Development Server

```bash
cd web
npm run dev
```

Visit `http://localhost:3000` to see the application.

## Environment Variables

### Server (.env)

Create a `.env` file in the `server/` directory:

```env
# Django Configuration
SECRET_KEY=your-secret-key-here
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# Database Configuration (optional - defaults to SQLite)
# DB_NAME=your_database_name
# DB_USER=your_database_user
# DB_PASSWORD=your_database_password
# DB_HOST=localhost
# DB_PORT=5432

# Email Configuration (Office 365)
EMAIL_HOST=smtp.office365.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_HOST_USER=your-email@domain.com
EMAIL_HOST_PASSWORD=your-email-password
DEFAULT_FROM_EMAIL=your-email@domain.com

# Logging
DJANGO_LOG_LEVEL=INFO
```

## Python Dependencies

The backend includes these packages:

- `Django==5.0.0` - Web framework
- `djangorestframework==3.14.0` - REST API framework
- `django-cors-headers==4.3.1` - CORS handling
- `python-dateutil==2.8.2` - Date utilities
- `pydantic==2.5.0` - Data validation
- `psycopg2-binary==2.9.9` - PostgreSQL adapter
- `requests==2.31.0` - HTTP library
- `python-dotenv==1.0.0` - Environment variable loading

## Database Configuration

### SQLite (Default)
No additional setup required. The database file will be created automatically.

### PostgreSQL (Optional)
1. Install PostgreSQL
2. Create a database and user
3. Update the `.env` file with database credentials
4. Run migrations: `python manage.py migrate`

## Email Configuration

The project is configured for Office 365 SMTP:

- **Host**: `smtp.office365.com`
- **Port**: `587`
- **TLS**: Enabled

Update the email settings in your `.env` file with your Office 365 credentials.

## API Documentation

Once the server is running, you can:

- Browse the API at `http://localhost:8000/api/`
- Access the Django admin at `http://localhost:8000/admin/`
- View API authentication at `http://localhost:8000/api-auth/`

## Deployment

### Environment Setup
1. Set `DEBUG=False` in production
2. Configure proper `SECRET_KEY`
3. Set appropriate `ALLOWED_HOSTS`
4. Configure PostgreSQL for production
5. Set up proper email credentials

### Security Considerations
- Never commit `.env` files to version control
- Use strong secret keys in production
- Configure HTTPS in production
- Review CORS settings for production domains

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

[Your License Here]
