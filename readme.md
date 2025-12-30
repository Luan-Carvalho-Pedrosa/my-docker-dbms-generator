# Bancos de Dados Relacionais no Docker com DBeaver    

![apresentação](images/apresentacao.PNG) 

## Desafios diários e justificativa  

### _"Funciona na minha máquina?"_  
No contexto do desenvolvimento de softwares, seja em ambientes corporativos, acadêmicos ou até mesmo para projetos pessoais, várias vezes temos o gargalo
produtivo de tentar instalar e rodar ferramentas que não estavam previamente no nosso ambiente de máquina. Algumas dessas ferramentas são classificadas
como **Sistemas Gerenciadores de Banco de Dados** (SGBDs), úteis para o armazenamento e manipulação dos dados a serem usados nas aplicações em desenvolvimento
ou em produção.  
Visando conter tal problemática, tem-se a **containerização**, processo que encapsula e isola aplicações
e suas dependências para o funcionamento das mesmas. Em resumo, a ferramenta seria executada em um ambiente
controlado, autônomo e portátil, chamado de **container**, separado do sistema operacional hospedeiro e 
possível de ser usado em qualquer outro.

#### Docker  

![docker_logo](images/docker_Logo.PNG)  

Atualmente, o Docker é a plataforma de containerização mais destacável.

##### Conceitos básicos

+ **Imagem Docker:** Pacote que contém as dependências necessárias para executar determinada aplicação.
+ **Container Docker:** É a instância executável da imagem.
+ **Volumes Docker:** Unidades de armazenamento dos containers para persistência e compartilhamento.
+ **Arquivos Docker:** 
    + **dockerfile:** Possui instruções para geração de uma imagem Docker.
    + **docker-compose:** Arquivo no formato *.yml* que define e executa de 1 a vários containers. 

### _"Como posso ver esse Banco?"_  
O mundo da TI nos apresenta variados SGBDs com diferentes características e objetivos específicos. É possível destacar o **PostgreSQL** 
e o **MySQL** que compartilham as semelhanças de serem relacionais (organizados em tabelas) e de código aberto, 
sendo acessíveis e flexíveis.  

![sgbds_logo](images/sgbd_logos.PNG)   

Porém, os dois sistemas mencionados possuem [destacáveis diferenças](https://aws.amazon.com/pt/compare/the-difference-between-mysql-vs-postgresql/) entre si (assim como os demais SGBDs), o que interfere na forma de visualizarmos para realização de atividades.
Diante disso, podemos usar o **DBeaver**, ferramenta que promove uma interface flexível para interação com os diversos SGBDs existentes.
![dbeaver_logo](images/dbeaver_logo.PNG) 

Com o DBeaver e o Docker em nossa máquina, podemos explorar diversos SGBDs, bastando apenas instalar e usar corretamente tais ferramentas.  

![dbeaver_selector](images/dbeaver_selector.PNG) 

## Instruções para usar os SGBDs  

+ [MySQL](mysql-generator/readme.md)
+ [PostgreSQL](postgresql-generator/readme.md)  

## Referências

+ [Introdução ao Docker (Substack)](https://ramazan001.substack.com/p/introduction-to-docker-a-comprehensive?utm_campaign=post&utm_medium=web)
+ [Containerização (IBM)](https://www.ibm.com/br-pt/think/topics/containerization)
+ [Imagens x Containers (AWS)](https://aws.amazon.com/pt/compare/the-difference-between-docker-images-and-containers/)
+ [Bancos Open Source (4Linux)](https://4linux.com.br/principais-banco-dados-open-source/)
+ [PostgreSQL x MySQL (AWS)](https://aws.amazon.com/pt/compare/the-difference-between-mysql-vs-postgresql/)
+ [Apresentação do DBeaver (Medium)](https://medium.com/@edilsonathaydejunior/dbeaver-explorando-o-universo-dos-bancos-de-dados-5e55048eaf08)