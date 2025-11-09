# Commands to Run Backend and Frontend

## Option 1: Run Both Together (Recommended)

From the root directory:

```bash
# Set Java 11 environment (macOS)
export JAVA_HOME=/opt/homebrew/opt/openjdk@11

# Run both backend and frontend together
npm run dev
```

This will start:
- Backend on: http://localhost:8080
- Frontend on: http://localhost:3000

---

## Option 2: Run Separately

### Backend Only

**Terminal 1:**
```bash
cd backend
export JAVA_HOME=/opt/homebrew/opt/openjdk@11
mvn spring-boot:run
```

Or from root:
```bash
export JAVA_HOME=/opt/homebrew/opt/openjdk@11
npm run backend
```

Backend will be available at: http://localhost:8080

### Frontend Only

**Terminal 2:**
```bash
cd frontend
npm install  # First time only
npm start
```

Or from root:
```bash
npm run frontend
```

Frontend will be available at: http://localhost:3000

---

## Quick Start Script

You can also create a simple start script:

```bash
#!/bin/bash
export JAVA_HOME=/opt/homebrew/opt/openjdk@11
npm run dev
```

Save as `start.sh`, make it executable:
```bash
chmod +x start.sh
./start.sh
```

---

## Prerequisites

1. **Backend:**
   - Java 11 installed
   - Maven installed
   - MySQL and MongoDB running

2. **Frontend:**
   - Node.js and npm installed
   - Run `npm install` in frontend directory (first time)

---

## Troubleshooting

If backend fails to start:
- Check MySQL and MongoDB are running
- Verify `config.properties` has correct database credentials
- Ensure JAVA_HOME is set correctly

If frontend fails to start:
- Run `npm install` in the frontend directory
- Check if port 3000 is already in use
