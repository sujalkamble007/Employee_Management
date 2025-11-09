# Employee Management System

A production-ready full-stack application for managing employees and departments, built with React and Spring Boot. This application provides a comprehensive solution for HR departments to efficiently manage employee data, track departments, and analyze organizational metrics.

<p align="center">
  <img src="img/logo.png" alt="Employee Management System Logo" style="border-radius: 10px" width="35%"/>
</p>

## 🚀 Features

- **Employee Management**: Complete CRUD operations for employee records
- **Department Management**: Organize and manage company departments
- **User Authentication**: Secure JWT-based authentication system
- **Dashboard Analytics**: Visual charts and metrics for employee data analysis
- **RESTful API**: Well-documented REST API with Swagger UI
- **Responsive Design**: Modern, mobile-friendly user interface
- **Production Ready**: Optimized for deployment on Vercel

## 🛠️ Tech Stack

### Frontend
- **React 18** - Modern UI library
- **Material-UI** - Component library
- **Tailwind CSS** - Utility-first CSS framework
- **Chart.js** - Data visualization
- **Axios** - HTTP client
- **React Router** - Client-side routing

### Backend
- **Spring Boot 2.7.5** - Java framework
- **Spring Data JPA** - Database abstraction
- **Spring Security** - Authentication & authorization
- **MySQL** - Relational database
- **MongoDB** - NoSQL database
- **JWT** - Token-based authentication
- **Swagger/OpenAPI** - API documentation

### DevOps
- **Docker** - Containerization
- **Vercel** - Frontend deployment
- **Maven** - Build tool

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- **Java 11** or higher
- **Maven 3.6+**
- **Node.js 16+** and npm
- **MySQL 8.0+**
- **MongoDB 4.4+**

## 🚀 Quick Start

### Option 1: Run Both Services Together (Recommended)

```bash
# Set Java 11 environment (macOS)
export JAVA_HOME=/opt/homebrew/opt/openjdk@11

# Install dependencies and run both services
npm install
npm run dev
```

This will start:
- **Backend**: http://localhost:8080
- **Frontend**: http://localhost:3000

### Option 2: Run Services Separately

#### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Set Java environment (macOS):**
   ```bash
   export JAVA_HOME=/opt/homebrew/opt/openjdk@11
   ```

3. **Install dependencies:**
   ```bash
   mvn install
   ```

4. **Configure database:**
   
   Create `config.properties` in the `backend` directory:
   ```properties
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DB=employee_management
   MYSQL_USER=root
   MYSQL_PASSWORD=your_password
   MYSQL_SSL_MODE=DISABLED
   MONGO_URI=mongodb://localhost:27017/employee_management
   ```

5. **Start the backend server:**
   ```bash
   mvn spring-boot:run
   ```

   Backend will be available at: http://localhost:8080

#### Frontend Setup

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Start the development server:**
   ```bash
   npm start
   ```

   Frontend will be available at: http://localhost:3000

## 📁 Project Structure

```
Employee-Management-Fullstack-App-master/
├── backend/                    # Spring Boot backend
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/           # Java source code
│   │   │   └── resources/      # Configuration files
│   │   └── test/               # Test files
│   ├── config.properties       # Database configuration
│   ├── pom.xml                 # Maven dependencies
│   └── Dockerfile              # Docker configuration
├── frontend/                    # React frontend
│   ├── src/
│   │   ├── components/         # React components
│   │   ├── services/           # API services
│   │   └── App.js              # Main app component
│   ├── public/                 # Static files
│   ├── package.json            # Node dependencies
│   └── Dockerfile              # Docker configuration
├── docker-compose.yml          # Docker orchestration
├── vercel.json                 # Vercel deployment config
├── package.json                # Root package scripts
└── README.md                   # This file
```

## 🔌 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/employees` | GET | Get all employees |
| `/api/employees/{id}` | GET | Get employee by ID |
| `/api/employees` | POST | Create new employee |
| `/api/employees/{id}` | PUT | Update employee |
| `/api/employees/{id}` | DELETE | Delete employee |
| `/api/departments` | GET | Get all departments |
| `/api/departments/{id}` | GET | Get department by ID |
| `/api/departments` | POST | Create new department |
| `/api/departments/{id}` | PUT | Update department |
| `/api/departments/{id}` | DELETE | Delete department |
| `/api/auth/login` | POST | User login |
| `/api/auth/register` | POST | User registration |
| `/swagger-ui.html` | GET | Swagger API documentation |

## 📚 API Documentation

Once the backend is running, access the interactive API documentation:

- **Swagger UI**: http://localhost:8080/swagger-ui.html
- **OpenAPI JSON**: http://localhost:8080/v3/api-docs

## 🐳 Docker Deployment

### Using Docker Compose

```bash
docker-compose up --build
```

This will start:
- Backend service on port 8080
- Frontend service on port 3000
- MySQL database on port 3306
- MongoDB on port 27017

### Individual Docker Builds

**Backend:**
```bash
cd backend
docker build -t employee-management-backend .
docker run -p 8080:8080 employee-management-backend
```

**Frontend:**
```bash
cd frontend
docker build -t employee-management-frontend .
docker run -p 3000:80 employee-management-frontend
```

## 🌐 Vercel Deployment

### Deploy Frontend to Vercel

1. **Connect your repository to Vercel:**
   - Go to [Vercel](https://vercel.com)
   - Import your GitHub repository
   - Vercel will auto-detect the React app

2. **Configure build settings:**
   - **Root Directory**: `frontend`
   - **Build Command**: `npm run build`
   - **Output Directory**: `build`
   - **Install Command**: `npm install`

3. **Environment Variables:**
   - Add `REACT_APP_API_URL` pointing to your backend API

4. **Deploy:**
   - Vercel will automatically deploy on every push to main branch

The `vercel.json` file is already configured for optimal deployment.

## 🧪 Testing

### Backend Tests

```bash
cd backend
mvn test
```

### Frontend Tests

```bash
cd frontend
npm test
```

## 📝 Available Scripts

### Root Directory

- `npm run dev` - Run both backend and frontend together
- `npm run backend` - Run backend only
- `npm run frontend` - Run frontend only
- `npm install` - Install all dependencies (frontend + backend)
- `npm start` - Run frontend only

### Backend Directory

- `mvn spring-boot:run` - Start Spring Boot application
- `mvn test` - Run unit tests
- `mvn install` - Install dependencies and build

### Frontend Directory

- `npm start` - Start development server
- `npm run build` - Build for production
- `npm test` - Run tests
- `npm run format` - Format code with Prettier

## 🔒 Security Features

- JWT-based authentication
- Password encryption with BCrypt
- CORS configuration
- Input validation
- SQL injection prevention (JPA)
- XSS protection

## 🐛 Troubleshooting

### Backend Issues

**Port 8080 already in use:**
```bash
# Find and kill the process
lsof -ti:8080 | xargs kill -9
```

**Database connection errors:**
- Verify MySQL and MongoDB are running
- Check `config.properties` credentials
- Ensure databases are accessible

**Java version issues:**
```bash
# Verify Java version
java -version

# Set JAVA_HOME (macOS)
export JAVA_HOME=/opt/homebrew/opt/openjdk@11
```

### Frontend Issues

**Port 3000 already in use:**
```bash
# Find and kill the process
lsof -ti:3000 | xargs kill -9
```

**Module not found errors:**
```bash
# Clean install
rm -rf node_modules package-lock.json
npm install
```

**API connection errors:**
- Verify backend is running on port 8080
- Check CORS configuration
- Verify API URL in frontend environment variables

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**SUJAL KAMBLE**

- Email: [kamble0000sujal@gmail.com](mailto:kamble0000sujal@gmail.com)
- Phone: 9518306867
- Location: Chakan, Pune

## 🙏 Acknowledgments

- Spring Boot team for the excellent framework
- React team for the powerful UI library
- Material-UI for the component library
- All open-source contributors

## 📞 Support

For support, email kamble0000sujal@gmail.com or create an issue in the repository.

---

**Built with ❤️ by SUJAL KAMBLE**
