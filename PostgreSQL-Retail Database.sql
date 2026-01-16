CREATE TABLE "Categories" (
  "category_id" integer PRIMARY KEY,
  "category_name" varchar,
  "description" text,
  "created_at" timestamp
);

CREATE TABLE "Customers" (
  "customer_id" integer PRIMARY KEY,
  "customer_name" varchar,
  "contact_name" varchar,
  "address" varchar,
  "city" varchar,
  "country" varchar,
  "phone" varchar,
  "created_at" timestamp
);

CREATE TABLE "Employees" (
  "employee_id" integer PRIMARY KEY,
  "first_name" varchar,
  "last_name" varchar,
  "title" varchar,
  "hire_date" date,
  "birth_date" date,
  "address" varchar,
  "city" varchar,
  "country" varchar,
  "phone" varchar,
  "reports_to" integer,
  "created_at" timestamp
);

CREATE TABLE "Shippers" (
  "shipper_id" integer PRIMARY KEY,
  "shipper_name" varchar,
  "phone" varchar,
  "created_at" timestamp
);

CREATE TABLE "Suppliers" (
  "supplier_id" integer PRIMARY KEY,
  "supplier_name" varchar,
  "contact_name" varchar,
  "address" varchar,
  "city" varchar,
  "country" varchar,
  "phone" varchar,
  "created_at" timestamp
);

CREATE TABLE "Products" (
  "product_id" integer PRIMARY KEY,
  "product_name" varchar,
  "supplier_id" integer NOT NULL,
  "category_id" integer NOT NULL,
  "unit_price" decimal,
  "units_in_stock" integer,
  "created_at" timestamp
);

CREATE TABLE "Orders" (
  "order_id" integer PRIMARY KEY,
  "customer_id" integer NOT NULL,
  "employee_id" integer NOT NULL,
  "shipper_id" integer NOT NULL,
  "order_date" timestamp,
  "required_date" timestamp,
  "shipped_date" timestamp,
  "freight" decimal,
  "created_at" timestamp
);

CREATE TABLE "Order_Details" (
  "order_detail_id" integer PRIMARY KEY,
  "order_id" integer NOT NULL,
  "product_id" integer NOT NULL,
  "quantity" integer,
  "unit_price" decimal,
  "discount" decimal,
  "created_at" timestamp
);

ALTER TABLE "Products" ADD FOREIGN KEY ("category_id") REFERENCES "Categories" ("category_id");

ALTER TABLE "Products" ADD FOREIGN KEY ("supplier_id") REFERENCES "Suppliers" ("supplier_id");

ALTER TABLE "Orders" ADD FOREIGN KEY ("customer_id") REFERENCES "Customers" ("customer_id");

ALTER TABLE "Orders" ADD FOREIGN KEY ("employee_id") REFERENCES "Employees" ("employee_id");

ALTER TABLE "Orders" ADD FOREIGN KEY ("shipper_id") REFERENCES "Shippers" ("shipper_id");

ALTER TABLE "Order_Details" ADD FOREIGN KEY ("order_id") REFERENCES "Orders" ("order_id");

ALTER TABLE "Order_Details" ADD FOREIGN KEY ("product_id") REFERENCES "Products" ("product_id");

ALTER TABLE "Employees" ADD FOREIGN KEY ("reports_to") REFERENCES "Employees" ("employee_id");
