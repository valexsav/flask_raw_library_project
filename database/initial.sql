CREATE TABLE IF NOT EXISTS public.books
(
    id integer NOT NULL DEFAULT nextval('books_id_seq'::regclass),
    title character varying(255) COLLATE pg_catalog."default" NOT NULL,
    author character varying(255) COLLATE pg_catalog."default" NOT NULL,
    genre character varying(50) COLLATE pg_catalog."default",
    rating integer,
    status character varying(50) COLLATE pg_catalog."default" DEFAULT 'want to read'::character varying,
    CONSTRAINT books_pkey PRIMARY KEY (id),
    CONSTRAINT books_rating_check CHECK (rating >= 1 AND rating <= 10)
)

CREATE TABLE IF NOT EXISTS public.book_notes
(
    id integer NOT NULL DEFAULT nextval('book_notes_id_seq'::regclass),
    book_id integer,
    note text COLLATE pg_catalog."default",
    CONSTRAINT book_notes_pkey PRIMARY KEY (id),
    CONSTRAINT book_notes_book_id_fkey FOREIGN KEY (book_id)
        REFERENCES public.books (id) MATCH SIMPLE
        ON UPDATE NO ACTION
        ON DELETE CASCADE
)

CREATE TABLE IF NOT EXISTS public.users
(
    id integer NOT NULL DEFAULT nextval('users_id_seq'::regclass),
    username text COLLATE pg_catalog."default" NOT NULL,
    password text COLLATE pg_catalog."default" NOT NULL,
    CONSTRAINT users_pkey PRIMARY KEY (id),
    CONSTRAINT users_username_key UNIQUE (username)
)