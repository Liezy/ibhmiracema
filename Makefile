# Makefile para projeto Django

# Comando padrão
.DEFAULT_GOAL := help

# Cores para output
BLUE = \033[36m
GREEN = \033[32m
YELLOW = \033[33m
RED = \033[31m
NC = \033[0m # No Color

# Comandos principais
.PHONY: dev
dev: ## Inicia ambiente de desenvolvimento Django
	@echo "$(GREEN)Iniciando ambiente de desenvolvimento...$(NC)"
	@.\venv\Scripts\activate && python manage.py runserver

.PHONY: server
server: ## Inicia o servidor Django
	@echo "$(BLUE)Iniciando servidor Django...$(NC)"
	@.\venv\Scripts\activate && python manage.py runserver

.PHONY: migrate
migrate: ## Executa migrações do Django
	@echo "$(BLUE)Executando migrações...$(NC)"
	@.\venv\Scripts\activate && python manage.py migrate

.PHONY: makemigrations
makemigrations: ## Cria novas migrações
	@echo "$(BLUE)Criando migrações...$(NC)"
	@.\venv\Scripts\activate && python manage.py makemigrations

.PHONY: shell
shell: ## Abre shell do Django
	@echo "$(BLUE)Abrindo Django shell...$(NC)"
	@.\venv\Scripts\activate && python manage.py shell

.PHONY: install
install: ## Instala dependências Python
	@echo "$(GREEN)Instalando dependências...$(NC)"
	@.\venv\Scripts\activate && pip install -r requirements.txt

.PHONY: freeze
freeze: ## Gera requirements.txt
	@echo "$(GREEN)Gerando requirements.txt...$(NC)"
	@.\venv\Scripts\activate && pip freeze > requirements.txt

.PHONY: clean
clean: ## Limpa arquivos temporários
	@echo "$(RED)Limpando arquivos temporários...$(NC)"
	@if exist "__pycache__" rmdir /s /q __pycache__
	@if exist "*.pyc" del /q *.pyc
	@if exist ".pytest_cache" rmdir /s /q .pytest_cache

.PHONY: clean-all
clean-all: ## Limpa tudo incluindo arquivos temporários
	@echo "$(RED)Limpeza completa...$(NC)"
	@if exist "__pycache__" rmdir /s /q __pycache__
	@if exist "*.pyc" del /q *.pyc
	@if exist ".pytest_cache" rmdir /s /q .pytest_cache
	@echo "$(GREEN)Limpeza concluída!$(NC)"

.PHONY: help
help: ## Mostra esta ajuda
	@echo "$(GREEN)Comandos disponíveis:$(NC)"
	@echo ""
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  $(BLUE)%-12s$(NC) %s\n", $$1, $$2}'
	@echo ""
	@echo "$(YELLOW)Exemplos:$(NC)"
	@echo "  make dev     # Inicia desenvolvimento completo"
	@echo "  make server  # Só o Django"
