# ShopEasy - E-commerce Application Setup Guide

## Prerequisites
- Java 11 or higher
- Maven 3.6 or higher
- MySQL 8.0 or higher

## Database Setup

### Prerequisites
- MySQL Server 8.0 or higher installed and running
- MySQL command-line client or MySQL Workbench

### Setup Instructions

1. **Create a new MySQL database and user**
   ```bash
   # Log in to MySQL as root
   mysql -u root -p
   ```
   
   ```sql
   -- Create the database
   CREATE DATABASE shopping_cart;
   
   -- Create a dedicated database user (recommended)
   CREATE USER 'shopping_user'@'localhost' IDENTIFIED BY 'shopping_pass';
   GRANT ALL PRIVILEGES ON shopping_cart.* TO 'shopping_user'@'localhost';
   FLUSH PRIVILEGES;
   ```

2. **Import the database schema and sample data**
   ```bash
   # Using MySQL command-line client
   mysql -u shopping_user -p shopping_cart < database/setup_database.sql
   ```
   
   Or if you're already in the MySQL shell:
   ```sql
   USE shopping_cart;
   SOURCE database/setup_database.sql;
   ```

### Default Credentials
- **Admin User**:
  - Email: admin@example.com
  - Password: admin123

### Database Schema Overview
- **user**: Stores user accounts and their information
- **product**: Contains product details
- **orders**: Tracks customer orders
- **transactions**: Records payment transactions
- **usercart**: Stores user shopping cart items

## Configuration
1. Copy the template configuration file:
   ```bash
   cp src/application.properties.template src/application.properties
   ```

2. Edit `src/application.properties` with your database credentials and email settings.

## Build and Run

### Using Maven with Jetty
```bash
mvn clean package
mvn jetty:run
```

The application will be available at: http://localhost:8090/shopping-cart/

## Default Login Credentials
- Admin: admin@gmail.com / admin
- User: guest@gmail.com / guest

## Troubleshooting

### Database Connection Issues
- Verify MySQL is running
- Check database credentials in `application.properties`
- Ensure the database and tables exist

### Email Configuration
For Gmail, you'll need to:
1. Enable "Less secure app access" or
2. Use an App Password if 2FA is enabled

### Port Already in Use
If port 8090 is in use, change it in `pom.xml` under the Jetty plugin configuration.

## Development
- The project uses Java 11 features
- Maven is used for dependency management
- Follows standard Maven project structure
