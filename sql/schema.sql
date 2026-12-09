-- A05 running example: online shop
DROP TABLE IF EXISTS order_item, orders, customer, product, category CASCADE;

CREATE TABLE category (
  id    BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  name  VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE product (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  category_id BIGINT NOT NULL REFERENCES category(id)
                     ON DELETE RESTRICT,
  name        VARCHAR(200) NOT NULL,
  price       NUMERIC(10,2) NOT NULL CHECK (price >= 0),
  stock       INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE customer (
  id     BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  email  VARCHAR(255) NOT NULL UNIQUE,
  name   VARCHAR(150) NOT NULL
);

CREATE TABLE orders (
  id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  customer_id BIGINT NOT NULL REFERENCES customer(id),
  status      VARCHAR(20) NOT NULL DEFAULT 'NEW'
              CHECK (status IN ('NEW','PAID','SHIPPED','CANCELLED')),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE order_item (
  order_id   BIGINT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
  product_id BIGINT NOT NULL REFERENCES product(id),
  quantity   INT NOT NULL CHECK (quantity > 0),
  unit_price NUMERIC(10,2) NOT NULL,
  PRIMARY KEY (order_id, product_id)
);

CREATE INDEX idx_product_category ON product(category_id);
CREATE INDEX idx_orders_customer  ON orders(customer_id);
