CREATE TABLE book (
    book_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(100),
    genre VARCHAR(50),
    price DECIMAL(10,2),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

create index idx_book_author on book(author);
create index idx_book_genre on book(genre);

explain analyze 
select * from book where author ilike '%Rowling%';

explain analyze 
select * from book where genre = 'Fantasy';

create index idx_book_genre on book(genre);
create index idx_book_title on book using gin(to_tsvector('english', title));

CLUSTER book USING idx_book_genre;

explain analyze 
select * from book where genre = 'Fantasy';