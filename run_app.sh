#!/bin/zsh

# This script starts the Poverty Resource Allocation System web application.
# It uses the specific Python virtual environment for this project to ensure all dependencies are correct.

echo "🚀 Starting the Poverty Resource Allocation System..."

# Get the absolute path to the directory containing this script.
# This makes the script runnable from anywhere.
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)

# Define the absolute path to the Python executable in your project's virtual environment.
PYTHON_EXEC="$SCRIPT_DIR/../.venv/bin/python"

# Define the absolute path to the Streamlit application file.
APP_FILE="$SCRIPT_DIR/fixed_app.py"

# Check if the Python executable exists before trying to run it.
if [ ! -f "$PYTHON_EXEC" ]; then
    echo "❌ Error: Python virtual environment not found at '$PYTHON_EXEC'"
    echo "Please ensure the '.venv' folder exists in the 'Machine Learning' directory."
    exit 1
fi

# Check if the main application file exists.
if [ ! -f "$APP_FILE" ]; then
    echo "❌ Error: Application file not found at '$APP_FILE'"
    exit 1
fi

# Launch the Streamlit app on port 8501.
echo "🌐 Launching app on http://localhost:8501"
"$PYTHON_EXEC" -m streamlit run "$APP_FILE" --server.port 8501
