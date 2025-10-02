--
-- ER/Studio Data Architect 8.5 SQL Code Generation
-- Company :      BMS
-- Project :      Petshop.DM1
-- Author :       BMS
--
-- Date Created : Monday, September 29, 2025 14:27:44
-- Target DBMS : MySQL 3.x
--

-- 
-- TABLE: petshop_customers 
--

CREATE TABLE petshop_customers(
    petshop_customer_id           INT             NOT NULL AUTO_INCREMENT,
    petshop_customer_name         VARCHAR(200)    NOT NULL,
    petshop_customer_phone        VARCHAR(15)     NOT NULL,
    petshop_customer_createdat    DATETIME        NOT NULL,
    petshop_customer_updatedat    DATETIME        NOT NULL,
    PRIMARY KEY (petshop_customer_id)
)ENGINE=INNODB
;



-- 
-- TABLE: petshop_employees 
--

CREATE TABLE petshop_employees(
    petshop_employee_id           INT             NOT NULL AUTO_INCREMENT,
    petshop_employee_name         VARCHAR(200)    NOT NULL,
    petshop_employee_phone        VARCHAR(15)     NOT NULL,
    petshop_employee_createdat    DATETIME        NOT NULL,
    petshop_employee_updatedat    DATETIME        NOT NULL,
    PRIMARY KEY (petshop_employee_id)
)ENGINE=INNODB
;



-- 
-- TABLE: petshop_order_details 
--

CREATE TABLE petshop_order_details(
    petshop_order_detail_id    INT               NOT NULL AUTO_INCREMENT,
    petshop_order_qty          INT               NOT NULL,
    petshop_order_total        DECIMAL(10, 2)    NOT NULL,
    petshop_order_createdat    DATETIME          NOT NULL,
    petshop_order_updatedat    DATETIME          NOT NULL,
    petshop_product_id         INT               NOT NULL,
    petshop_order_id           INT               NOT NULL,
    PRIMARY KEY (petshop_order_detail_id)
)ENGINE=INNODB
;



-- 
-- TABLE: petshop_orders 
--

CREATE TABLE petshop_orders(
    petshop_order_id           INT            NOT NULL AUTO_INCREMENT,
    petshop_order_number       VARCHAR(50)    NOT NULL,
    petshop_order_date         DATETIME       NOT NULL,
    petshop_order_createdat    DATETIME       NOT NULL,
    petshop_order_updatedat    DATETIME       NOT NULL,
    petshop_customer_id        INT            NOT NULL,
    petshop_employee_id        INT            NOT NULL,
    PRIMARY KEY (petshop_order_id)
)ENGINE=INNODB
;



-- 
-- TABLE: petshop_product_types 
--

CREATE TABLE petshop_product_types(
    petshop_product_type_id            INT             NOT NULL AUTO_INCREMENT,
    petshop_product_type_name          VARCHAR(200)    NOT NULL,
    petshop_product_typ_createdat      DATETIME        NOT NULL,
    petshop_product_types_updatedat    DATETIME        NOT NULL,
    PRIMARY KEY (petshop_product_type_id)
)ENGINE=INNODB
;



-- 
-- TABLE: petshop_products 
--

CREATE TABLE petshop_products(
    petshop_product_id           INT               NOT NULL AUTO_INCREMENT,
    petshop_product_name         VARCHAR(200)      NOT NULL,
    petshop_product_price        DECIMAL(10, 2)    NOT NULL,
    petshop_product_qty          INT               NOT NULL,
    petshop_product_createat     DATETIME          NOT NULL,
    petshop_product_updatedat    DATETIME          NOT NULL,
    petshop_product_type_id      INT               NOT NULL,
    PRIMARY KEY (petshop_product_id)
)ENGINE=INNODB
;



-- 
-- TABLE: petshop_order_details 
--

ALTER TABLE petshop_order_details ADD CONSTRAINT Refpetshop_products4 
    FOREIGN KEY (petshop_product_id)
    REFERENCES petshop_products(petshop_product_id)
;

ALTER TABLE petshop_order_details ADD CONSTRAINT Refpetshop_orders6 
    FOREIGN KEY (petshop_order_id)
    REFERENCES petshop_orders(petshop_order_id)
;


-- 
-- TABLE: petshop_orders 
--

ALTER TABLE petshop_orders ADD CONSTRAINT Refpetshop_customers1 
    FOREIGN KEY (petshop_customer_id)
    REFERENCES petshop_customers(petshop_customer_id)
;

ALTER TABLE petshop_orders ADD CONSTRAINT Refpetshop_employees2 
    FOREIGN KEY (petshop_employee_id)
    REFERENCES petshop_employees(petshop_employee_id)
;


-- 
-- TABLE: petshop_products 
--

ALTER TABLE petshop_products ADD CONSTRAINT Refpetshop_product_types3 
    FOREIGN KEY (petshop_product_type_id)
    REFERENCES petshop_product_types(petshop_product_type_id)
;


