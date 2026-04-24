# Azure deployment notes

## Step-by-step Azure Deployment Guide

### 1. Create an Azure Container Registry (ACR)
- In the Azure Portal, search for "Container Registries" and click "Create".
- Fill in the required details (resource group, registry name, region, SKU).
- After creation, go to the registry and note the Login server (e.g., myregistry.azurecr.io).
- Under "Access keys", enable admin user and copy the username and password.

### 2. Add GitHub Secrets
- In your GitHub repository, go to **Settings > Secrets and variables > Actions**.
- Add the following secrets:
  - `AZURE_CONTAINER_REGISTRY_LOGIN_SERVER` (e.g., myregistry.azurecr.io)
  - `AZURE_CONTAINER_REGISTRY_USERNAME` (from ACR Access keys)
  - `AZURE_CONTAINER_REGISTRY_PASSWORD` (from ACR Access keys)

### 3. Create an Azure Web App for Containers
- In the Azure Portal, search for "App Services" and click "Create".
- Choose "Docker Container" as the publish option.
- Fill in the required details (resource group, app name, region).
- For the image source, select "Azure Container Registry" and choose your registry and image.
- After creation, go to the Web App and note the app name.
- Add the secret `AZURE_WEBAPP_NAME` in GitHub (the app name you chose).

### 4. Configure Ports
- The Dockerfile exposes port 8080 (HTTP) and 2222 (SSH).
- In the Azure Web App, set the "WEBSITES_PORT" application setting to `8080`.
- For SSH (optional, not recommended for production), configure Azure networking to allow port 2222.

### 5. Trigger the GitHub Action
- Push to the `main` branch to trigger the workflow.
- The workflow will build the Docker image, push it to ACR, and deploy it to your Web App.
- Monitor the Actions tab for progress and logs.

### 6. Access Your Application
- Once deployed, access your app at `https://<AZURE_WEBAPP_NAME>.azurewebsites.net`.
- For SSH (if enabled), connect to `<webapp-ip>:2222` with user `root` and password `quarkus`.

### 7. Troubleshooting
- Check the "Logs" section in Azure Web App for container logs.
- Use the "Kudu"/"Advanced Tools" in Azure for deeper diagnostics.
- Review GitHub Actions logs for build/deploy errors.

---

1. **Container Registry**: Ensure your Azure Container Registry (ACR) is created and credentials are stored as GitHub secrets:
   - AZURE_CONTAINER_REGISTRY_LOGIN_SERVER
   - AZURE_CONTAINER_REGISTRY_USERNAME
   - AZURE_CONTAINER_REGISTRY_PASSWORD

2. **Web App**: Create an Azure Web App for Containers and set the app name as the secret AZURE_WEBAPP_NAME.

3. **Ports**: The Dockerfile exposes 8080 (HTTP) and 2222 (SSH). Configure your Web App to use port 8080 for HTTP traffic.

4. **SSH**: For remote SSH access, configure Azure networking to allow port 2222 if needed (not recommended for production).

5. **Build**: The workflow builds and pushes the Docker image to ACR, then deploys it to your Web App.

6. **Secrets**: Add all required secrets in your GitHub repository settings under "Settings" > "Secrets and variables" > "Actions".
