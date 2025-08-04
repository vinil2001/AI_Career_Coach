# AI Career Backend

## Description
AI Career Backend is an ASP.NET Core web application that provides an API for interacting with OpenAI GPT models. The application is designed to provide career advice and consultations through artificial intelligence.

## Features
- RESTful API for sending requests to OpenAI
- Integration with OpenAI GPT-3.5-turbo
- Secure API key storage through User Secrets
- CORS support for frontend applications

## Installation and Setup

### Prerequisites
- .NET 8.0 SDK
- OpenAI API key (get one at https://platform.openai.com/settings/organization/api-keys)

## Quick Start

### Option 1: Automated Setup (Recommended)

**Windows:**
```bash
git clone <repository-url>
cd AiCareerBackend
.\setup.bat
```

**Linux/Mac:**
```bash
git clone <repository-url>
cd AiCareerBackend
chmod +x setup.sh
./setup.sh
```

Then set your OpenAI API key:
```bash
dotnet user-secrets set "OpenAI:ApiKey" "your-actual-api-key-here"
```

### Option 2: Manual Setup

1. **Clone the project**
   ```bash
   git clone <repository-url>
   cd AiCareerBackend
   ```

2. **Configure OpenAI API key**
   ```bash
   # Initialize User Secrets (if not already done)
   dotnet user-secrets init
   
   # Add API key
   dotnet user-secrets set "OpenAI:ApiKey" "sk-your-actual-openai-api-key-here"
   ```

3. **Install dependencies**
   ```bash
   dotnet restore
   ```

4. **Build the project**
   ```bash
   dotnet build
   ```

## Running the Application

### Standard run
```bash
dotnet run
```
The application will be available at: https://localhost:5001 or http://localhost:5000

### Run on custom port
```bash
dotnet run --urls "http://localhost:5002"
```

## API Usage

### Endpoint: POST /api/ai

**URL:** `http://localhost:5000/api/ai`

**Headers:**
```
Content-Type: application/json
```

**Request Body:**
```json
{
  "message": "Your message to the AI assistant"
}
```

**Response:**
```json
"Response from the AI assistant"
```

### Example usage with curl
```bash
curl -X POST http://localhost:5000/api/ai \
  -H "Content-Type: application/json" \
  -d '{"message": "Give me advice about IT career"}'
```

### Example usage with JavaScript
```javascript
const response = await fetch('http://localhost:5000/api/ai', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    message: 'Give me advice about IT career'
  })
});

const aiResponse = await response.text();
console.log(aiResponse);
```

## Project Structure

```
AiCareerBackend/
├── Controllers/
│   └── AiController.cs          # API controller for OpenAI
├── Properties/
│   └── launchSettings.json      # Launch settings
├── wwwroot/                     # Static files
├── Program.cs                   # Application entry point
├── appsettings.json            # Application configuration
├── appsettings.Development.json # Development configuration
└── AiCareerBackend.csproj      # Project file
```

## Security

### User Secrets
API keys are stored in User Secrets, which provides:
- No secrets in code
- Secure storage on developer's system
- Automatic exclusion from git repository

### User Secrets Location
Windows: `%APPDATA%\Microsoft\UserSecrets\{UserSecretsId}\secrets.json`

## Common Issues and Solutions

### HTTP 429 "Too Many Requests"
**Cause:** Exceeded request limit to OpenAI API
**Solution:** 
- Check usage at https://platform.openai.com/usage
- Add credits to your OpenAI account
- Wait for limit reset

### "Failed to get response from OpenAI API"
**Causes:**
- Incorrect API key
- Insufficient funds in account
- Network issues

**Solutions:**
- Verify API key correctness
- Check OpenAI account balance
- Check internet connection

### Port error on startup
**Solution:** Use a different port
```bash
dotnet run --urls "http://localhost:5002"
```

## Development

### Adding new features
1. Create a new controller in the `Controllers/` folder
2. Add necessary services in `Program.cs`
3. Update documentation

### Testing
```bash
# Run tests (if available)
dotnet test

# Check build
dotnet build --configuration Release
```

## License
[Specify project license]

## Contact
[Specify contact information]
