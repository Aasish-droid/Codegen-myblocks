# Codegen Application Documentation

## Overview

The Codegen Application is a comprehensive tool designed to generate code for different programming languages using LLM (Large Language Model) providers. It allows users to create and manage projects, modules, and generate code with various language options.

## Project Structure

### Core Components

1. **App**
   - `app/page.js` - Main application component that orchestrates all other components
   - `app/layout.js` - Root layout component that includes global styles and theme provider
   - `app/globals.css` - Global CSS styles including Tailwind configuration

2. **Components**
   - UI Components
     - `components/ui/` - Contains all shadcn/ui components (button, card, input, etc.)
     - `components/theme-provider.js` - Provides theme context for light/dark mode
     - `components/theme-toggle.js` - Toggle button for switching between light and dark modes
   
   - Feature Components
     - `components/project-list.js` - Displays list of projects
     - `components/module-list.js` - Displays modules for a selected project
     - `components/code-display.js` - Displays generated code with copy functionality
     - `components/input-panel.js` - Input form for project generation
     - `components/status-panel.js` - Shows status of various operations
     - `components/message-panel.js` - Displays system messages
     - `components/database-editor.js` - Interface for editing database entries
     - `components/module-editor.js` - Interface for editing module details
     - `components/llm-config-modal.js` - Modal for configuring LLM settings
     - `components/task-history.js` - Displays history of user tasks
     - `components/api-key-manager.js` - Interface for managing API keys
     - `components/auto-suggest-input.js` - Enhanced input with auto-suggestions
     - `components/error-boundary.js` - Error handling component

3. **Server**
   - `server/index.js` - Main server file that handles API requests
   - `server/api-key-manager.js` - Server-side API key management
   - `server/llm-service.js` - Service for interacting with LLM providers
   - `server/project-service.js` - Service for project management
   - `server/codegen_script.py` - Python script for code generation
   - `server/modulegenv4.py` - Python script for module generation
   - `server/modulegenv6.py` - Updated Python script for module generation
   - `server/generate_projectv2.py` - Python script for project generation
   - `server/migrate-db.js` - Database migration script
   - `server/schema.sql` - Database schema definition

4. **Library**
   - `lib/api.js` - Client-side API functions for interacting with the server
   - `lib/utils.js` - Utility functions

### Configuration Files

- `next.config.js` - Next.js configuration
- `tailwind.config.js` - Tailwind CSS configuration
- `postcss.config.js` - PostCSS configuration
- `package.json` - Project dependencies and scripts
- `.gitignore` - Git ignore configuration
- `Dockerfile` - Docker configuration for containerization
- `docker-compose.prod.yml` - Docker Compose configuration for production
- `docker-entrypoint.sh` - Docker entrypoint script

## Features

### 1. Project Management
- Create new projects
- View existing projects
- Generate code for projects

### 2. Module Management
- View modules for a project
- Generate code for modules
- Download generated code
- Download QA scripts

### 3. Code Generation
- Support for multiple programming languages (PHP, Java, Django, JavaScript)
- Integration with various LLM providers (OLLAMA, GROQ, MISTRAL, etc.)
- Code display with syntax highlighting

### 4. Database Management
- View and edit database entries
- Database schema migration

### 5. User Interface
- Light/dark mode toggle
- Task history tracking
- Message notifications
- Status indicators
- Auto-suggestions for project names

### 6. API Key Management
- Save and manage API keys for different LLM providers
- Test API key connections
- View existing API keys

## How to Use

### Setting Up

1. **Configure LLM Provider**
   - When you first open the application, you'll be prompted to configure an LLM provider
   - Select a provider and enter an API key if required
   - For local providers like OLLAMA, no API key is needed

2. **Generate a Project**
   - Enter a project name in the input field
   - Click "Generate Project" to create a new project

3. **Work with Modules**
   - Select a project from the project list
   - View modules for the selected project
   - Select a programming language
   - Click "Generate Code" to generate code for a module

4. **Download Code**
   - After generating code, you can download it using the "Download Code" button
   - You can also download QA scripts using the "Download QA Script" button

5. **Manage API Keys**
   - Click the key icon in the header to open the API Key Manager
   - Add, view, and manage your API keys

6. **Toggle Theme**
   - Click the sun/moon icon in the header to toggle between light and dark modes

7. **View Task History**
   - The Task History panel shows a record of your actions
   - Click on a task to view details

## Technical Details

### Database Schema

The application uses a MySQL database with the following main tables:
- `AIA_PROJECT` - Stores project information
- `AIA_MODULE` - Stores module information
- `AIA_MODULE_DATABASES` - Stores module database information
- `AIA_MODULES_CODEGEN` - Stores code generation information
- `LLM_PROVIDERS` - Stores information about LLM providers
- `LLM_DETAILS` - Stores API keys for LLM providers

### API Endpoints

The server provides the following main endpoints:
- `/projects` - Get all projects
- `/modules` - Get modules for a project
- `/run-script` - Generate code for a module
- `/modulegen-pythonapp` - Generate a project
- `/download-code/:module_id/:language` - Download generated code
- `/download-qa-script/:moduleId` - Download QA script
- `/api/table/:tableName` - Get data from a table
- `/api/table/:tableName/:id` - Update or delete a row in a table
- `/check-llm` - Check if an LLM record exists
- `/set-api-key` - Store an API key
- `/test-connection` - Test an API key connection

### LLM Integration

The application supports multiple LLM providers:
- OLLAMA (local)
- GROQ
- MISTRAL
- OPENROUTER
- DEEPSEEK
- LLAMA3.2 (local)

Each provider has its own configuration and API integration.

## Extending the Application

### Adding a New LLM Provider

1. Add the provider configuration to `LLM_CONFIG` in `server/llm-service.js`
2. Add the provider to the `llmOptions` array in `components/llm-config-modal.js`
3. Implement the API integration in `server/index.js`

### Adding a New Programming Language

1. Update the language selection in `components/input-panel.js`
2. Add language support in the code generation scripts
3. Update the file extension mapping in `server/index.js`

### Adding New UI Components

1. Create a new component in the `components` directory
2. Import and use the component in `app/page.js`
3. Add any necessary styles to the component

## Troubleshooting

### Common Issues

1. **Connection Errors**
   - Check that the server is running
   - Verify the API URL in the environment variables
   - Check network connectivity

2. **API Key Issues**
   - Verify that the API key is valid
   - Check that the API key has the necessary permissions
   - Ensure the API key is properly formatted

3. **Code Generation Failures**
   - Check the server logs for errors
   - Verify that the selected LLM provider is available
   - Check that the module information is complete

4. **Database Issues**
   - Verify database connection settings
   - Check that the database schema is up to date
   - Run the migration script if necessary

## Environment Variables

The application uses the following environment variables:
- `NEXT_PUBLIC_API_URL` - URL for the API server
- `PORT` - Port for the server
- `DB_HOST` - Database host
- `DB_USER` - Database user
- `DB_PASSWORD` - Database password
- `DB_NAME` - Database name
- `DB_PORT` - Database port
- `OLLAMA_API_URL` - URL for the OLLAMA API
- Various API keys for different LLM providers

## Deployment

The application can be deployed using Docker:
1. Build the Docker image: `docker build -t codegen-app .`
2. Run the container: `docker run -p 5500:5500 -p 4054:4054 codegen-app`

Alternatively, you can use Docker Compose:
1. Run `docker-compose -f docker-compose.prod.yml up`

For manual deployment:
1. Build the Next.js application: `npm run build`
2. Start the server: `npm run server`
3. Start the Next.js application: `npm start`

