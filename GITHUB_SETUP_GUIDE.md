# GitHub Repository Setup Guide

## Quick Steps to Create and Push Repository

### 1. Create Repository on GitHub (5 minutes)

1. Open: https://github.com/new
2. Fill in:
   - **Repository name:** `carrental-frontend`
   - **Description:** `Car Rental Management System - Frontend with Docker`
   - **Visibility:** Public (or Private if you prefer)
3. **IMPORTANT:** Do NOT check any initialization options
4. Click **Create repository**

You'll see a page with instructions. Copy the repository URL. It should look like:
```
https://github.com/YOUR_USERNAME/carrental-frontend.git
```

### 2. Update Local Git Remote

Open PowerShell or Command Prompt and run:

```bash
cd c:\Users\mouni\OneDrive\Desktop\carrental-frontend-main\carrental-frontend-main

# Remove old remote
git remote remove origin

# Add new GitHub repository as remote
# Replace YOUR_USERNAME with your actual GitHub username
git remote add origin https://github.com/YOUR_USERNAME/carrental-frontend.git

# Verify it worked
git remote -v
```

Expected output:
```
origin  https://github.com/YOUR_USERNAME/carrental-frontend.git (fetch)
origin  https://github.com/YOUR_USERNAME/carrental-frontend.git (push)
```

### 3. Push Code to GitHub

```bash
# Push main branch
git push -u origin main

# Push feature branch
git push -u origin feature/add-docker
```

### 4. Verify on GitHub

1. Go to: https://github.com/YOUR_USERNAME/carrental-frontend
2. You should see all files and commits
3. Check both branches: `main` and `feature/add-docker`

---

## What's Being Pushed

### Main Files (on feature/add-docker branch)
- ✅ Dockerfile (Production)
- ✅ Dockerfile.dev (Development)
- ✅ docker-compose.yml (Production compose)
- ✅ docker-compose.dev.yml (Development compose)
- ✅ .dockerignore
- ✅ .env.example
- ✅ DOCKER_DEPLOYMENT_GUIDE.md
- ✅ ADMIN_DEPLOYMENT_GUIDE.md
- ✅ deploy.sh (Linux/macOS script)
- ✅ deploy.bat (Windows script)
- ✅ README.md (Updated with Docker info)
- ✅ .gitignore (Updated)
- ✅ All source code files

### Total Commits
- Original commits from previous setup
- Latest: Docker and Docker Compose configuration
- Latest: Deployment scripts and admin guide

---

## Common Issues & Solutions

### Issue: "fatal: No such remote"
**Solution:** You need to add the remote first:
```bash
git remote add origin https://github.com/YOUR_USERNAME/carrental-frontend.git
```

### Issue: "Repository not found"
**Solution:** 
1. Create the repository on GitHub first
2. Make sure you're using the correct URL
3. Verify your GitHub username and repository name

### Issue: "Permission denied (publickey)"
**Solution:** Set up SSH keys or use HTTPS with token:
```bash
# Use HTTPS with Personal Access Token
git remote set-url origin https://YOUR_USERNAME:YOUR_TOKEN@github.com/YOUR_USERNAME/carrental-frontend.git
```

Or generate SSH keys: https://docs.github.com/en/authentication/connecting-to-github-with-ssh

### Issue: "fatal: not a git repository"
**Solution:** Make sure you're in the correct directory:
```bash
cd c:\Users\mouni\OneDrive\Desktop\carrental-frontend-main\carrental-frontend-main
git status
```

---

## Using the Setup Script

Run the helper script:
```bash
cd c:\Users\mouni\OneDrive\Desktop\carrental-frontend-main\carrental-frontend-main
setup-github.bat
```

This will:
1. Ask for your GitHub username
2. Ask for repository name
3. Configure the remote
4. Show you next steps

---

## Final Verification Checklist

- [ ] GitHub repository created at: https://github.com/YOUR_USERNAME/carrental-frontend
- [ ] Local git remote updated: `git remote -v`
- [ ] Code pushed to main branch: `git push -u origin main`
- [ ] Code pushed to feature branch: `git push -u origin feature/add-docker`
- [ ] All files visible on GitHub
- [ ] Commits are visible on GitHub
- [ ] README.md displays correctly
- [ ] Docker files are present

---

## Next Steps After Pushing

1. **Create a Pull Request (Optional)**
   - Go to your GitHub repository
   - Click "Compare & pull request"
   - Merge `feature/add-docker` into `main`

2. **Protect Main Branch**
   - Settings → Branches
   - Add rule for `main` branch
   - Require pull request reviews

3. **Set Up Branch Protection**
   - Settings → Branches
   - Require status checks to pass

4. **Enable GitHub Pages (Optional)**
   - Settings → Pages
   - Deploy from main branch

5. **Add CI/CD (Optional)**
   - Create `.github/workflows/` directory
   - Add GitHub Actions workflow files

---

## Support Resources

- GitHub Getting Started: https://docs.github.com/en/get-started
- Git Commands Reference: https://git-scm.com/docs
- Connecting to GitHub: https://docs.github.com/en/authentication

---

**Questions?** Refer to the ADMIN_DEPLOYMENT_GUIDE.md or DOCKER_DEPLOYMENT_GUIDE.md for detailed Docker deployment instructions.
