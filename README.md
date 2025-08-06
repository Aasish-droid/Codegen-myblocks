# Codegen Application - AI-Powered Code Generation Platform

A comprehensive AI-powered application that generates full-stack code from Business Requirements Documents (BRD) using multiple LLM providers.

## 🚀 Features

### Core Functionality
- **BRD Upload & Processing**: Upload .docx, .pdf, or .txt BRD files for automatic code generation
- **AI-Powered BRD Generation**: Generate comprehensive BRDs using multiple LLM providers
- **BRD Editing & Regeneration**: Edit generated BRDs and regenerate with user suggestions
- **Multi-LLM Support**: Integration with GROQ, OLLAMA, MISTRAL, and OpenRouter
- **Real-time Status Tracking**: Monitor generation progress with live updates
- **Project Management**: Organize and manage multiple projects
- **Module Generation**: Generate React components, Python scripts, and database schemas
- **Selenium Test Generation**: Automatic test case generation for quality assurance

### BRD Management Features
- **Template System**: Pre-built templates for common business systems (E-commerce, CRM, LMS, etc.)
- **Interactive Editor**: Edit BRDs directly in the application with rich text support
- **Version History**: Track all BRD versions with timestamps and restore functionality
- **User Suggestions**: Provide feedback and suggestions for BRD improvement
- **AI Regeneration**: Regenerate BRDs incorporating user feedback and suggestions
- **Download Support**: Export BRDs as text files for sharing and collaboration

### Technical Features
- **Database Schema Generation**: Automatic SQL schema creation
- **API Endpoint Generation**: RESTful API endpoints with documentation
- **Frontend Component Generation**: React components with modern UI patterns
- **Backend Logic Generation**: Python scripts for business logic
- **Error Handling**: Comprehensive error handling and recovery mechanisms
- **Logging**: Detailed logging for debugging and monitoring

## 🏗️ Architecture

### Frontend (Next.js 14 + React 18)
- Modern React application with TypeScript support
- Tailwind CSS for styling with dark/light theme support
- Shadcn/ui component library for consistent UI
- Real-time status updates and progress tracking

### Backend (Node.js + Express)
- RESTful API endpoints for all operations
- File upload handling with multer
- Database integration with MySQL
- LLM service integration with multiple providers

### Python Orchestration
- BRD parsing and analysis
- Code generation using LLM providers
- Database schema generation
- Selenium test case generation

### Database (MySQL)
- Project tracking and management
- Generation status and logs
- BRD version history
- API key management

## 📋 Prerequisites

- Node.js 18+ and npm
- Python 3.8+ with required packages
- MySQL database
- LLM API keys (GROQ, MISTRAL, OpenRouter)
- Ollama (optional, for local LLM)

## 🛠️ Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd codegen-app-llmselection-prod-version13
   ```

2. **Install dependencies**
   ```bash
   # Frontend dependencies
   npm install

   # Backend dependencies
   cd server
   npm install

   # Python dependencies
   pip install -r requirements.txt
   ```

3. **Configure environment variables**
   ```bash
   # Create .env file
   cp .env.example .env

   # Configure your settings
   NEXT_PUBLIC_API_URL=http://localhost:4054
   DB_HOST=localhost
   DB_USER=your_username
   DB_PASSWORD=your_password
   DB_NAME=your_database
   ```

## 🚀 Starting the Application

### Development Mode
```bash
# Start both frontend and backend
npm run dev:all

# Or start them separately
npm run dev      # Frontend on http://localhost:5500
npm run server   # Backend on http://localhost:4054
```

### Production Mode
```bash
# Build and start
npm run build
npm run start
```

## 🌐 Access Points

- **Frontend Application:** http://localhost:5500
- **Backend API:** http://localhost:4054

## 📚 API Documentation

### BRD Management Endpoints

#### Generate BRD
```http
POST /api/generate-brd
Content-Type: application/json

{
  "projectName": "My Project",
  "prompt": "Create a BRD for a task management system",
  "llmProvider": "GROQ",
  "userSuggestions": "Include mobile app requirements"
}
```

#### Regenerate BRD
```http
POST /api/regenerate-brd
Content-Type: application/json

{
  "projectName": "My Project",
  "currentBrd": "Existing BRD content...",
  "userSuggestions": "Add more security requirements",
  "llmProvider": "GROQ"
}
```

#### Get BRD Templates
```http
GET /api/brd-templates
```

### Project Management Endpoints

#### Upload BRD File
```http
POST /api/generate-from-brd
Content-Type: multipart/form-data

projectName: "My Project"
brdFile: [file]
```

#### Generate from BRD Content
```http
POST /api/generate-from-brd-content
Content-Type: application/json

{
  "projectName": "My Project",
  "brdContent": "Complete BRD content..."
}
```

#### Get Project Status
```http
GET /api/project-status/{projectId}
```

## 🎯 BRD Templates

The application includes pre-built templates for common business systems:

- **E-commerce Platform**: User management, product catalog, shopping cart, payments
- **Real Estate Management**: Property listings, agent management, client tracking
- **Hospital Management**: Patient records, doctor management, billing
- **Learning Management System**: Course management, student tracking, assessments
- **Inventory Management**: Stock tracking, supplier management, reporting
- **Customer Relationship Management**: Lead management, sales tracking, support
- **Task Management**: Project management, team collaboration, progress tracking
- **Restaurant Management**: Menu management, order processing, staff scheduling

## 🔧 Configuration

### LLM Provider Configuration

The application supports multiple LLM providers:

- **GROQ**: Fastest generation, recommended for production
- **OLLAMA**: Local deployment, no API costs
- **MISTRAL**: High-quality output, good for complex requirements
- **OpenRouter**: Access to multiple models, flexible pricing

### Database Configuration

Configure your MySQL database in the environment variables:

```env
DB_HOST=localhost
DB_USER=your_username
DB_PASSWORD=your_password
DB_NAME=your_database
```

### File Upload Configuration

The application supports multiple file formats:
- **BRD Files**: .docx, .pdf, .txt
- **Generated Files**: .jsx, .py, .sql, .txt

## 🐛 Troubleshooting

### Common Issues

1. **LLM API Failures**
   - Check API key configuration
   - Verify API quotas and limits
   - System automatically falls back to alternative providers

2. **File Processing Errors**
   - Ensure files are in supported formats
   - Check file size limits
   - Verify file permissions

3. **Database Connection Issues**
   - Verify database credentials
   - Check database server status
   - Ensure proper network connectivity

4. **Generation Timeouts**
   - Check LLM provider status
   - Verify network connectivity
   - Consider using faster providers (GROQ)

### Logs and Debugging

- **Application Logs**: Check server/logs/ directory
- **API Logs**: Monitor server console output
- **Frontend Logs**: Check browser developer console
- **Database Logs**: Check MySQL error logs

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🆘 Support

For support and questions:
- Check the documentation in `BRD_FEATURES.md`
- Review the troubleshooting section
- Check application logs for detailed error information
- Ensure all prerequisites are properly configured

## 🔮 Future Enhancements

- BRD validation and completeness checking
- Stakeholder review and approval workflows
- Export to Word, PDF, and HTML formats
- Real-time collaboration on BRD editing
- Integration with project management tools
- Advanced analytics and quality metrics
- Industry-specific templates and compliance frameworks

## Troubleshooting: BRD Extraction and AIA_TASKS Population

1. When you upload a BRD, the backend parses the file and calls an LLM to extract symptoms, precautions, and features.
2. Each extracted item is inserted into the `AIA_TASKS` table with the appropriate `TASK_NAME`.
3. Debug prints in the backend (see `server/modulegenv6.py`) will show:
   - `RUNNING UPDATED MODULEGENV6 - DEBUG CHECK`
   - `DEBUG: Attempting to insert BRD upload event for ...`
   - `DEBUG: Successfully inserted BRD upload event into AIA_TASKS`
   - `DEBUG: Inserted symptoms/precautions/features for module ... into AIA_TASKS`
   - Or, `ERROR: Failed to insert ...`
4. Use the API endpoints `/api/projects/[projectId]/symptoms` and `/api/projects/[projectId]/precautions` to fetch results for a project.
5. The frontend will display both summaries if the backend and DB are working correctly.

If you do not see the debug prints or data in the table, check:
- That you are running the updated backend code
- That your `.env` DB settings are correct
- That your database schema matches the expected columns

