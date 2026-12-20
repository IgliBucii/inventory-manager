CREATE TABLE IF NOT EXISTS category(
    categoryId INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(40) UNIQUE NOT NULL
    );


CREATE TABLE IF NOT EXISTS product(
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(40) NOT NULL,
    price DECIMAL CHECK(price>= 0) NOT NULL,
    quantity INTEGER CHECK(quantity >= 0) NOT NULL,
    categoryId INTEGER,
    FOREIGN KEY(categoryId) REFERENCES category(categoryId)
    );
