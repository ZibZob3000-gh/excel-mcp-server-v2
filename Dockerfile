# Use the official Python image
FROM python:3.11-slim

# Install uv (fast Python package installer)
RUN pip install uv

# Set work directory
WORKDIR /app

# Copy project files
COPY . .

# Install Python dependencies via uv
RUN uv pip install --system .

# Expose the MCP port
EXPOSE 8017

# Start the MCP server
CMD ["excel-mcp-server", "streamable-http"]
FROM ubuntu:latest
LABEL authors="ThibaudVandendooren"

ENTRYPOINT ["top", "-b"]