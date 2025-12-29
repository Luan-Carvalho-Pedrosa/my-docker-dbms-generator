# Gerador de banco PostgreSQL via docker!  
![apresentação](images/apresentacao.PNG) 

## Comandos básicos de gerenciamento pelo docker

### Ativar serviço do banco:
``` bash
docker compose up -d
```

### Desativar serviço:
``` bash
docker compose down
```

### Desativar serviço e remover containers e volumes caso precise:
```bash
docker compose down -v
```

### Remover imagens (útil para limpar o cache) caso precise:
```bash
docker image prune -a
```


## Conetando-se ao banco pelo DBeaver

### Passo 1:
Clique nos botões seguindo a ordem indicada na imagem.

![Passo 1](images/conexao_dbeaver_01.PNG "passo 1")

### Passo 2:
Insira as informaçoes do banco. Algumas já aparecerão como preenchidos, mas alguns devem ser inseridos de acordo   
com o arquivo **docker-compose**:  
* __Banco de Dados__: *POSTGRES_DB* no campo _environment_.  
* __Nome de usuário__: *POSTGRES_USER* no campo _environment_.
* __Senha__: *POSTGRES_PASSWORD* , também no campo _environment_.
* __Porta__: Primeiro valor decladrado no campo _ports_

![Passo 2](images/conexao_dbeaver_02.PNG "passo 2")


### Conclusão:  

Conectando-se corretamente, você conseguirá visualizar e acessar o banco de dados aqui:  

![Conclusão](images/conexao_dbeaver_03.PNG "conclusão")

## Explore o PostgreSQL!
Conseguindo acessar o banco pela interface do DBeaver, explore suas funcionalidades.
Na pasta **scripts**, estão localizados alguns comandos SQL.  

Segue o exemplo de um comando de criação:  
```sql
CREATE SCHEMA empresa AUTHORIZATION postgres;;
```


## Referências

### Link do tutorial que auxiliou no desenvolvimento do projeto.

Link: [Tutorial no Medium](https://amanda-pach.medium.com/postgres-com-docker-d1fc0470ced4)    
Autor do tutorial: [Amanda Alves](https://amanda-pach.medium.com/)
