# Online Shopping System

A Java Swing-based online shopping cart application with MySQL database integration developed as a university project.

## Project Description

This is a desktop application for an online shopping system that allows users to:
- Login with authentication using a MySQL database
- Browse and add products to their cart (Grocery, Electronics, and Clothes)
- Process payments
- Manage orders in the database

The application uses Java Swing for the GUI and JDBC for database connectivity.

## Features

- **User Authentication**: Database-backed login system using UserDAO
- **Product Catalog**: Browse products across three categories:
  - Grocery items (e.g., Rice)
  - Electronic items (e.g., Laptop)
  - Clothing items (e.g., Shirt)
- **Shopping Cart**: Add items to cart with real-time quantity updates
- **Order Management**: Create and store orders in the database
- **Payment Processing**: Simple payment form interface

## Technology Stack

- **Language**: Java 21
- **GUI Framework**: Java Swing
- **Database**: MySQL
- **Build Tool**: Apache Ant (NetBeans project)
- **JDBC Driver**: MySQL Connector/J 8.0.33

## Prerequisites

Before running this application, ensure you have:

1. **Java Development Kit (JDK) 21 or higher**
   - Download from: https://www.oracle.com/java/technologies/downloads/

2. **MySQL Server 8.0 or higher**
   - Download from: https://dev.mysql.com/downloads/mysql/

3. **MySQL Connector/J 8.0.33**
   - Download from: https://dev.mysql.com/downloads/connector/j/
   - Or use the one included in the `lib` directory

4. **Apache Ant** (if building from command line)
   - Download from: https://ant.apache.org/bindownload.cgi
   - Or use NetBeans IDE which includes Ant

## Database Setup

1. **Create the Database**:
   ```bash
   mysql -u root -p
   ```
   ```sql
   CREATE DATABASE onlineShopping;
   ```

2. **Run the Schema Script**:
   ```bash
   mysql -u root -p onlineShopping < schema.sql
   ```
   
   This will create the following tables:
   - `users` - Store user account information
   - `products` - Store product details
   - `orders` - Store order information
   - `order_details` - Store order line items
   
   The script also populates sample data including:
   - Default user: username=`admin`, password=`1234`
   - Sample products in all three categories

3. **Configure Database Connection**:
   
   The application uses environment variables for database configuration. You can either:
   
   **Option A: Set Environment Variables**
   ```bash
   export DB_URL="jdbc:mysql://localhost:3306/onlineShopping?useSSL=false&serverTimezone=UTC"
   export DB_USER="root"
   export DB_PASS="your_password"
   ```
   
   **Option B: Modify DBConnection.java**
   
   Edit `src/DBConnection.java` and change the default values:
   ```java
   private static final String URL = "jdbc:mysql://localhost:3306/onlineShopping?useSSL=false&serverTimezone=UTC";
   private static final String USER = "root";
   private static final String PASS = "your_password";
   ```

## Installation & Setup

### Option 1: Using NetBeans IDE (Recommended)

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/Gavinduachintha/Online-shopping-system.git
   cd Online-shopping-system
   ```

2. **Add MySQL Connector JAR**:
   - Create a `lib` directory in the project root if it doesn't exist
   - Copy `mysql-connector-java-8.0.33.jar` to the `lib` directory

3. **Open in NetBeans**:
   - Open NetBeans IDE
   - File → Open Project
   - Select the `Online-shopping-system` folder
   - NetBeans will automatically detect it as an Ant project

4. **Build the Project**:
   - Right-click on the project → Clean and Build

### Option 2: Using Command Line with Ant

1. **Clone the Repository**:
   ```bash
   git clone https://github.com/Gavinduachintha/Online-shopping-system.git
   cd Online-shopping-system
   ```

2. **Add MySQL Connector JAR**:
   ```bash
   mkdir -p lib
   # Copy mysql-connector-java-8.0.33.jar to lib/
   ```

3. **Build the Project**:
   ```bash
   ant clean
   ant compile
   ant jar
   ```

## Running the Application

### Option 1: From NetBeans
- Right-click on the project → Run
- Or select `LoginForm.java` and click Run File

### Option 2: From Command Line

1. **Run LoginForm** (Main Entry Point):
   ```bash
   java -cp "build/classes:lib/mysql-connector-java-8.0.33.jar" LoginForm
   ```

2. **Test Database Connection**:
   ```bash
   java -cp "build/classes:lib/mysql-connector-java-8.0.33.jar" DBTest
   ```

### Option 3: Run JAR file
```bash
java -cp "dist/OnlineShoppingSystem.jar:lib/mysql-connector-java-8.0.33.jar" LoginForm
```

## Default Login Credentials

After running the `schema.sql` script, you can login with:
- **Username**: `admin`
- **Password**: `1234`

Other test users:
- Username: `user1`, Password: `pass123`
- Username: `testuser`, Password: `test123`

## Project Structure

```
Online-shopping-system/
├── src/                          # Source code
│   ├── LoginForm.java           # Login interface
│   ├── ShopForm.java            # Main shopping interface
│   ├── PaymentForm.java         # Payment interface
│   ├── User.java                # User model (legacy)
│   ├── Product.java             # Abstract Product class
│   ├── Grocery.java             # Grocery product type
│   ├── Electronic.java          # Electronic product type
│   ├── Clothes.java             # Clothes product type
│   ├── DBConnection.java        # Database connection helper
│   ├── UserDAO.java             # User data access object
│   ├── ProductDAO.java          # Product data access object
│   ├── OrderDAO.java            # Order data access object
│   └── DBTest.java              # Database connection test
├── lib/                         # External libraries
│   └── mysql-connector-java-8.0.33.jar
├── schema.sql                   # Database schema and sample data
├── build.xml                    # Ant build configuration
├── nbproject/                   # NetBeans project files
└── README.md                    # This file
```

## Key Classes

### Model Classes
- **Product**: Abstract base class for all products
- **Grocery, Electronic, Clothes**: Concrete product types

### DAO (Data Access Object) Classes
- **UserDAO**: Handles user authentication
- **ProductDAO**: Manages product CRUD operations
- **OrderDAO**: Manages order creation and details

### GUI Forms
- **LoginForm**: User authentication interface
- **ShopForm**: Main shopping cart interface (accepts userId)
- **PaymentForm**: Payment processing interface

### Utility Classes
- **DBConnection**: Manages database connections with MySQL
- **DBTest**: Tests database connectivity

## Testing Database Connection

To verify your database setup is correct, run:

```bash
java -cp "build/classes:lib/mysql-connector-java-8.0.33.jar" DBTest
```

Expected output:
```
Connection OK: jdbc:mysql://localhost:3306/onlineShopping?useSSL=false&serverTimezone=UTC
Products: [1: Rice [Grocery] x100, 2: Laptop [Electronic] x50, ...]
```

## Troubleshooting

### Connection Issues

**Problem**: `SQLException: Access denied for user 'root'@'localhost'`
- **Solution**: Check your MySQL credentials in environment variables or `DBConnection.java`

**Problem**: `SQLException: Unknown database 'onlineShopping'`
- **Solution**: Create the database using `CREATE DATABASE onlineShopping;`

**Problem**: `ClassNotFoundException: com.mysql.cj.jdbc.Driver`
- **Solution**: Ensure `mysql-connector-java-8.0.33.jar` is in the `lib/` directory and in classpath

### Build Issues

**Problem**: Compilation errors about missing classes
- **Solution**: Ensure all source files are in the `src/` directory and MySQL connector is in classpath

**Problem**: NetBeans cannot find the project
- **Solution**: Ensure `build.xml` and `nbproject/` directory exist

## Development Team

- **Developer**: NexGenDevs
- **Project Type**: University Submission
- **Course**: [Add your course name/code]

## License

This project is created for educational purposes as part of a university assignment.

## Contributing

This is a university project. For any issues or suggestions, please contact the development team.

## Future Enhancements

- Password encryption (currently using plain text)
- Shopping cart persistence
- Product images
- Search and filter functionality
- Admin panel for product management
- Order history viewing
- Multi-user session management
- Payment gateway integration

## Notes

- The application currently stores passwords in plain text. For production use, implement proper password hashing (BCrypt, etc.)
- The GUI is built using NetBeans GUI Builder (form files not included in src/)
- Make sure MySQL server is running before starting the application
- The application uses JDBC connection pooling could be added for better performance
