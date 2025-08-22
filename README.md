# E-Commerce Project

A complete e-commerce solution with a Node.js backend (MongoDB) and Flutter mobile app.

## Project Structure

```
EcomProject/
├── backend/                 # Node.js Backend API
│   ├── controllers/        # Business logic controllers
│   │   ├── authController.js
│   │   ├── productController.js
│   │   ├── orderController.js
│   │   ├── categoryController.js
│   │   └── userController.js
│   ├── models/            # MongoDB models
│   │   ├── User.js
│   │   ├── Product.js
│   │   ├── Category.js
│   │   └── Order.js
│   ├── routes/            # API routes
│   │   ├── auth.js
│   │   ├── products.js
│   │   ├── orders.js
│   │   ├── categories.js
│   │   └── users.js
│   ├── middleware/        # Custom middleware
│   │   └── auth.js
│   ├── server.js          # Main server file
│   ├── package.json       # Dependencies
│   └── env.example        # Environment variables template
├── flutter_app/           # Flutter Mobile App
│   ├── lib/
│   │   ├── models/        # Data models
│   │   ├── providers/     # State management
│   │   ├── screens/       # UI screens
│   │   ├── utils/         # Utilities and constants
│   │   └── main.dart      # App entry point
│   └── pubspec.yaml       # Flutter dependencies
└── README.md              # Project documentation
```

## Backend Features

### API Endpoints

#### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user

#### Products
- `GET /api/products` - Get all products (with pagination, search, filtering)
- `GET /api/products/:id` - Get product by ID
- `POST /api/products` - Create product (Admin only)
- `PUT /api/products/:id` - Update product (Admin only)
- `DELETE /api/products/:id` - Delete product (Admin only)

#### Categories
- `GET /api/categories` - Get all categories
- `GET /api/categories/:id` - Get category by ID
- `POST /api/categories` - Create category (Admin only)
- `PUT /api/categories/:id` - Update category (Admin only)
- `DELETE /api/categories/:id` - Delete category (Admin only)

#### Orders
- `POST /api/orders` - Create new order
- `GET /api/orders/myorders` - Get user orders
- `GET /api/orders/:id` - Get order by ID
- `GET /api/orders` - Get all orders (Admin only)
- `PUT /api/orders/:id/deliver` - Update order status (Admin only)

#### Users
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile
- `PUT /api/users/password` - Update user password

### Database Models

- **User**: Authentication, profile, role-based access
- **Product**: Product details, images, pricing, inventory
- **Category**: Product categorization
- **Order**: Order management, status tracking

## Flutter App Features

### Screens
- Splash Screen
- Home Screen (Product listing, categories)
- Product Detail Screen
- Cart Screen
- Checkout Screen
- Profile Screen
- Orders Screen
- Login/Register Screens

### State Management
- Provider pattern for state management
- Separate providers for Auth, Cart, Products, and Orders

### Key Features
- User authentication
- Product browsing and search
- Shopping cart functionality
- Order placement and tracking
- User profile management
- Responsive UI design

## Setup Instructions

### Backend Setup

1. **Install Dependencies**
   ```bash
   cd backend
   npm install
   ```

2. **Environment Configuration**
   ```bash
   cp env.example .env
   # Edit .env with your MongoDB URI and JWT secret
   ```

3. **Database Setup**
   - Install MongoDB locally or use MongoDB Atlas
   - Update MONGODB_URI in .env file

4. **Run Backend**
   ```bash
   npm run dev  # Development mode
   npm start    # Production mode
   ```

### Flutter App Setup

1. **Install Flutter**
   - Follow [Flutter installation guide](https://flutter.dev/docs/get-started/install)

2. **Install Dependencies**
   ```bash
   cd flutter_app
   flutter pub get
   ```

3. **Run App**
   ```bash
   flutter run
   ```

## API Configuration

### Base URL
- Development: `http://localhost:5000/api`
- Production: Update in `flutter_app/lib/utils/constants.dart`

### Authentication
- JWT-based authentication
- Token stored in app local storage
- Automatic token refresh

## Development Guidelines

### Backend
- Follow MVC pattern with controllers
- Use async/await for database operations
- Implement proper error handling
- Use validation middleware
- Follow RESTful API conventions

### Flutter
- Use Provider for state management
- Implement proper error handling
- Follow Material Design guidelines
- Use constants for colors and strings
- Implement proper navigation

## Dependencies

### Backend
- Express.js - Web framework
- Mongoose - MongoDB ODM
- JWT - Authentication
- bcryptjs - Password hashing
- express-validator - Input validation
- CORS - Cross-origin support

### Flutter
- Provider - State management
- HTTP/Dio - API communication
- Hive - Local storage
- Go Router - Navigation
- Cached Network Image - Image caching
- Carousel Slider - Image carousels

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

MIT License - see LICENSE file for details 