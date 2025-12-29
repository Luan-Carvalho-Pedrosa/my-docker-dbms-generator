CREATE TABLE public.usuarios (
	us_id serial NOT NULL,
	us_login varchar NOT NULL,
	us_password varchar NOT NULL,
	us_nome varchar NOT NULL,
	us_birth_date date NOT NULL,
	CONSTRAINT usuarios_pk PRIMARY KEY (us_id),
	CONSTRAINT usuarios_unique UNIQUE (us_login)
);
