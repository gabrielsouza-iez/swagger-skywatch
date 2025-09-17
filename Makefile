# Makefile para automatizar a atualização do Swagger UI

.PHONY: update

# O alvo 'update' executa todas as etapas necessárias
update: proto proto-fabrica move-swagger restart-docker

# Etapa 1: Gera o arquivo swagger a partir dos .proto no backend
proto:
	@echo "--> Gerando o arquivo swagger a partir dos .proto..."
	@cd ../backend && make proto

proto-fabrica:
	@echo "--> Gerando o arquivo swagger a partir dos .proto..."
	@cd ../fabrica-backend && make proto

# Etapa 2: Move o arquivo gerado para o diretório do Nginx
move-swagger:
	@echo "--> Movendo o dados.swagger.json para o diretório html..."
	@mv ../backend/swagger/dados.swagger.json ./html/dados.swagger.json

	@echo "--> Movendo o sso.swagger.json para o diretório html..."
	@mv ../backend/swagger/sso.swagger.json ./html/sso.swagger.json

	@echo "--> Movendo o fabrica.swagger.json para o diretório html..."
	@mv ../fabrica-backend/swagger/fabrica.swagger.json ./html/fabrica.swagger.json

	@echo "--> Movendo o auth.swagger.json para o diretório html..."
	@mv ../fabrica-backend/swagger/auth.swagger.json ./html/auth.swagger.json
	
	@echo "--> Movendo o empresa.swagger.json para o diretório html..."
	@mv ../fabrica-backend/swagger/empresa.swagger.json ./html/empresa.swagger.json

	@echo "--> Movendo o usuario.swagger.json para o diretório html..."
	@mv ../fabrica-backend/swagger/usuario.swagger.json ./html/usuario.swagger.json


# Etapa 3: Reinicia o container do Docker para aplicar as mudanças
restart-docker:
	@echo "--> Reiniciando o serviço do Docker..."
	@docker-compose restart swagger-ui

all: update