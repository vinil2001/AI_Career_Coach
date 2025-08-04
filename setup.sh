#!/bin/bash

echo "Setting up AI Career Backend..."
echo

echo "1. Restoring NuGet packages..."
dotnet restore
if [ $? -ne 0 ]; then
    echo "Error: Failed to restore packages"
    exit 1
fi

echo
echo "2. Building the project..."
dotnet build
if [ $? -ne 0 ]; then
    echo "Error: Failed to build project"
    exit 1
fi

echo
echo "3. Initializing User Secrets..."
dotnet user-secrets init
if [ $? -ne 0 ]; then
    echo "Warning: User Secrets may already be initialized"
fi

echo
echo "Setup completed successfully!"
echo
echo "NEXT STEPS:"
echo "1. Get your OpenAI API key from: https://platform.openai.com/settings/organization/api-keys"
echo "2. Run this command to set your API key:"
echo "   dotnet user-secrets set \"OpenAI:ApiKey\" \"your-actual-api-key-here\""
echo "3. Start the application:"
echo "   dotnet run"
echo
