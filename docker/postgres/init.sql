-- Lab 7: Database per Service

-- Read database names from environment
\getenv product_db POSTGRES_DB
\getenv user_db POSTGRES_USER_DB
\getenv order_db POSTGRES_ORDER_DB

-- Read service credentials
\getenv product_user PRODUCT_DB_USER
\getenv product_password PRODUCT_DB_PASSWORD

\getenv user_user USER_DB_USER
\getenv user_password USER_DB_PASSWORD

\getenv order_user ORDER_DB_USER
\getenv order_password ORDER_DB_PASSWORD

-- Create separate roles
CREATE ROLE :"product_user" WITH LOGIN NOSUPERUSER
    NOCREATEDB NOCREATEROLE PASSWORD :'product_password';

CREATE ROLE :"user_user" WITH LOGIN NOSUPERUSER
    NOCREATEDB NOCREATEROLE PASSWORD :'user_password';

CREATE ROLE :"order_user" WITH LOGIN NOSUPERUSER
    NOCREATEDB NOCREATEROLE PASSWORD :'order_password';

-- Create separate databases
-- Product database is created by Docker PostgreSQL
ALTER DATABASE :"product_db" OWNER TO :"product_user";

CREATE DATABASE :"user_db" OWNER :"user_user";
CREATE DATABASE :"order_db" OWNER :"order_user";

-- Revoke public access
REVOKE ALL PRIVILEGES ON DATABASE :"product_db" FROM PUBLIC;
REVOKE ALL PRIVILEGES ON DATABASE :"user_db" FROM PUBLIC;
REVOKE ALL PRIVILEGES ON DATABASE :"order_db" FROM PUBLIC;

-- Grant connection permissions
GRANT CONNECT ON DATABASE :"product_db" TO :"product_user";
GRANT CONNECT ON DATABASE :"user_db" TO :"user_user";
GRANT CONNECT ON DATABASE :"order_db" TO :"order_user";