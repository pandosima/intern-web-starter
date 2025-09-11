#!/bin/bash

# HR System Development Startup Script
echo "🚀 Starting HR System Development Environment..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if virtual environment exists
if [ ! -d ".venv" ]; then
    echo -e "${YELLOW}⚠️  Virtual environment not found. Creating one...${NC}"
    python3 -m venv .venv
    source .venv/bin/activate
    pip install -r requirements/base.txt
else
    echo -e "${GREEN}✅ Virtual environment found${NC}"
    source .venv/bin/activate
fi

# Start Django backend in background
echo -e "${BLUE}🐍 Starting Django backend server...${NC}"
cd backend
python manage.py runserver 127.0.0.1:8000 &
DJANGO_PID=$!
echo -e "${GREEN}✅ Django backend running on http://127.0.0.1:8000 (PID: $DJANGO_PID)${NC}"

# Go back and start Nuxt frontend
cd ../business
echo -e "${BLUE}🎨 Starting Nuxt frontend server...${NC}"
npm run dev &
NUXT_PID=$!
echo -e "${GREEN}✅ Nuxt frontend running on http://127.0.0.1:3008 (PID: $NUXT_PID)${NC}"

echo ""
echo -e "${GREEN}🎉 HR System is ready!${NC}"
echo -e "📱 Frontend: ${BLUE}http://127.0.0.1:3008${NC}"
echo -e "🛠️  Backend API: ${BLUE}http://127.0.0.1:8000${NC}"
echo -e "👥 HR Employees: ${BLUE}http://127.0.0.1:3008/hrm/employees${NC}"
echo -e "🔑 HR Roles: ${BLUE}http://127.0.0.1:3008/hrm/roles${NC}"
echo ""
echo -e "${YELLOW}💡 Press Ctrl+C to stop both servers${NC}"

# Function to cleanup on exit
cleanup() {
    echo -e "\n${YELLOW}🛑 Stopping servers...${NC}"
    kill $DJANGO_PID $NUXT_PID 2>/dev/null
    echo -e "${GREEN}✅ Servers stopped${NC}"
    exit 0
}

# Trap SIGINT (Ctrl+C) to cleanup
trap cleanup SIGINT

# Wait for user interrupt
wait
