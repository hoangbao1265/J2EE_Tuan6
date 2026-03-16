-- ============================================
-- Tạo database
-- ============================================
CREATE DATABASE IF NOT EXISTS productdb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE productdb;

-- ============================================
-- Bảng category
-- ============================================
CREATE TABLE IF NOT EXISTS category (
    id   INT         NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Bảng product
-- ============================================
CREATE TABLE IF NOT EXISTS product (
    id          INT          NOT NULL AUTO_INCREMENT,
    name        VARCHAR(200) NOT NULL,
    image       VARCHAR(200),
    price       BIGINT       NOT NULL,
    category_id INT,
    PRIMARY KEY (id),
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id) REFERENCES category(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Dữ liệu mẫu - Category
-- ============================================
INSERT INTO category (name) VALUES
    ('Điện thoại'),
    ('Laptop'),
    ('Phụ kiện'),
    ('Máy tính bảng');

-- ============================================
-- Dữ liệu mẫu - Product
-- ============================================
INSERT INTO product (name, image, price, category_id) VALUES
    ('iPhone 15 Pro Max', 'iphone15promax.jpg',  34990000, 1),
    ('Samsung Galaxy S24', 'samsungs24.jpg',      22990000, 1),
    ('MacBook Air M2',    'macbookairm2.jpg',     28990000, 2),
    ('Dell XPS 15',       'dellxps15.jpg',        35000000, 2),
    ('AirPods Pro',       'airpodspro.jpg',        6490000, 3),
    ('iPad Air 5',        'ipadair5.jpg',          17990000, 4);

-- ============================================
-- Bảng account
-- ============================================
CREATE TABLE IF NOT EXISTS account (
    id         INT          NOT NULL AUTO_INCREMENT,
    login_name VARCHAR(100) NOT NULL,
    password   VARCHAR(200) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Bảng role
-- ============================================
CREATE TABLE IF NOT EXISTS role (
    id   INT         NOT NULL AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Bảng AccountRole 
-- ============================================
CREATE TABLE IF NOT EXISTS AccountRole (
    account_id INT NOT NULL,
    role_id    INT NOT NULL,
    PRIMARY KEY (account_id, role_id),
    CONSTRAINT fk_account_role_account
        FOREIGN KEY (account_id) REFERENCES account(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_account_role_role
        FOREIGN KEY (role_id) REFERENCES role(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Dữ liệu mẫu - Account & Role
-- ============================================
INSERT INTO account (login_name, password) VALUES
    ('admin', '$2a$12$S38D59tb/r/ag3pLoFzDiOanMvMGpxdJ6ZC8dkwjBYDEpXeCqfnu.'),
    ('user1', '$2a$12$PmiWjsD7IbJaekxElvab9LdnMVXjL3H0UqiqM7rjhH9B32mOxY7y.');

INSERT INTO role (name) VALUES
    ('ROLE_ADMIN'),
    ('ROLE_USER');

INSERT INTO AccountRole (account_id, role_id) VALUES
    (1, 1),
    (2, 2);
