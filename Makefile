# MLX InfoChat Monorepo

.PHONY: help install install-server install-web run-api run-web dev

help:
	@echo "Available commands:"
	@echo "  install        - Install all dependencies"
	@echo "  install-server - Install Python dependencies"
	@echo "  install-web    - Install Node.js dependencies"
	@echo "  run-api        - Start Django development server"
	@echo "  run-web        - Start Next.js development server"
	@echo "  dev            - Start both servers concurrently"

install: install-server install-web

install-server:
	@echo "Installing Python dependencies..."
	@echo "Note: Consider using a virtual environment (python3 -m venv venv && source venv/bin/activate)"
	cd server && pip3 install -r requirements.txt

install-web:
	@echo "Installing Node.js dependencies..."
	cd web && npm install

run-api:
	@echo "Starting Django development server..."
	cd server && python3 manage.py runserver

run-web:
	@echo "Starting Next.js development server..."
	cd web && npm run dev

dev:
	@echo "Starting both servers..."
	@echo "Django API will run on http://localhost:8000"
	@echo "Next.js app will run on http://localhost:3000"
	@make -j2 run-api run-web
