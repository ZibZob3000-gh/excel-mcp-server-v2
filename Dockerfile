# Use Python slim image
FROM python:3.11-slim

WORKDIR /app

# Copy project files
COPY . .

# Install dependencies
RUN pip install --upgrade pip
RUN pip install .

# Environment variables
ENV FASTMCP_PORT=8017
ENV EXCEL_FILES_PATH=/data

# Expose the port (optional, mostly for clarity)
EXPOSE 8017

# Start MCP server using dynamic port
CMD ["sh", "-c", "excel-mcp-server streamable-http --port ${FASTMCP_PORT}"]
