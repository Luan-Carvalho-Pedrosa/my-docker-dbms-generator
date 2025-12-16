-- mydb.users definição

CREATE TABLE mydb.users (
	us_id INT auto_increment NOT NULL,
	us_login varchar(100) NOT NULL,
	us_password varchar(100) NOT NULL,
	us_name varchar(100) NOT NULL,
	us_birth_date DATETIME NOT NULL,
	CONSTRAINT Users_PK PRIMARY KEY (us_id),
	CONSTRAINT us_login_uk UNIQUE KEY (us_login)
)
ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;
CREATE INDEX Users_us_login_IDX USING BTREE ON mydb.users (us_login);