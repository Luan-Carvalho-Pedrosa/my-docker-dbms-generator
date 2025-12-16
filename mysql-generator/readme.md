# Gerador de banco MySql via docker!  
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

### Desativar serviço e remover containers e volumes (banco e dados do Keycloak) caso precise:
```bash
docker compose down -v
```

### Remover imagens (útil para limpar o cache) caso precise:
```bash
docker image prune -a
```

## Habilitar conexão ao banco além do container

### Passo 1: Conectando-se ao servidor MySQL de dentro do container.
```bash
docker exec -it my-mysql bash
```

### Passo 2: Assim que estiver dentro do container, você pode se conectar ao servidor.
```bash
mysql -u root -p
```
Obs: A senha será solicitada. Insira o valor inserido no atributo __MYSQL_ROOT_PASSWORD__ do docker compose.

### Passo 3: Crie um novo banco de dados para efetuar testes.
```sql
CREATE DATABASE MYSQLTESTE;
```

### Passo 4: Altere a restrição de conexão.
```sql
update mysql.user set host='%' where user='root';
```

### Passo 5: Habilitar alterações.
```sql
FLUSH PRIVILEGES;
```
## Conetando-se ao banco pelo DBeaver

### Passo 1:
Clique nos botões seguindo a ordem indicada na imagem.

![Passo 1](images/conexao_dbeaver_01.PNG "passo 1")

### Passo 2:
Insira as informaçoes do banco. Algumas já aparecerão como preenchidos, mas alguns devem ser inseridos de acordo   
com o arquivo **docker-compose**:  
* __Banco de Dados__: *MYSQL_DATABASE* no campo _environment_.
* __Senha__: *MYSQL_ROOT_PASSWORD* , também no campo _environment_.
* __Porta__: Primeiro valor decladrado no campo _ports_

![Passo 2](images/conexao_dbeaver_02.PNG "passo 2")

### Passo 3:
Ainda no menu de conexão, vá na aba __Propiedades do driver__ e coloque como **true** o valor  
da propriedade **alowPublicKeyRetrival**. Certificando isso, teste a  conexão e clique em  
 __Concluir__.

![Passo 3](images/conexao_dbeaver_03.PNG "passo 3")

### Conclusão:  

Conectando-se corretamente, você conseguirá visualizar e acessar o banco de dados aqui:  

![Conclusão](images/conexao_dbeaver_04.PNG "conclusão")

## Explore o MySql!
Conseguindo acessar o banco pela interface do DBeaver, explore suas funcionalidades.
Na pasta **scripts**, estão localizados alguns comandos SQL.  

Segue o exemplo de um comando de criação:  
```sql
CREATE DATABASE `testes`;
```


## Referências

### Link do tutorial que auxiliou no desenvolvimento do projeto.

Link: [Tutorial no Medium](https://medium.com/@alan-vieira/rodando-mysql-no-docker-e6e05b727196)    
Autor do tutorial: [Alan Vieira](https://medium.com/@alan-vieira)
