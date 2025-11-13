# 🚀 Deployment Guide: Regression Methods TLM

This guide provides step-by-step instructions for deploying the Regression Methods Teaching Learning Material across multiple platforms.

## 📋 Prerequisites

### System Requirements
- Git (latest version)
- Node.js 18+ (for validation scripts)
- Modern web browser
- Internet connection

### Repository Setup
```bash
# Clone the repository
git clone https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD.git
cd Regression_Methods_Teaching_Learning_Material_MBBS_MD

# Install dependencies (optional, for validation)
npm install -g html-validate markdownlint-cli
```

---

## 🌐 GitHub Pages Deployment (Primary)

### Automated Deployment via GitHub Actions
The repository includes automated CI/CD that deploys to GitHub Pages on every push to main/master.

#### Setup Steps:
1. **Enable GitHub Pages**:
   - Go to repository Settings → Pages
   - Source: "GitHub Actions"
   - Save

2. **Verify Deployment**:
   - GitHub Actions will automatically run on push
   - Check Actions tab for build status
   - Live URL: `https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/`

#### Manual Deployment (if needed):
```bash
# Build locally
npm run build

# Deploy to gh-pages branch
npm run deploy
```

### Custom Domain Setup (Optional)
```bash
# Add CNAME file to repository root
echo "regression-tlm.hssling.dev" > CNAME

# Commit and push
git add CNAME
git commit -m "Add custom domain"
git push origin main
```

---

## 🔄 Netlify Deployment (Mirror)

### Method 1: Git Integration
1. **Connect Repository**:
   - Sign up/Login to [Netlify](https://netlify.com)
   - Click "New site from Git"
   - Choose GitHub and select repository

2. **Build Settings**:
   ```
   Branch: main
   Build command: cp Regression_TLM_Complete.html index.html
   Publish directory: .
   ```

3. **Environment Variables** (optional):
   - Add any analytics or tracking codes

4. **Deploy**:
   - Netlify will auto-deploy on git push
   - Custom domain: `regression-tlm.netlify.app`

### Method 2: Drag & Drop (Quick)
1. **Build locally**:
   ```bash
   # Copy main file as index.html
   cp Regression_TLM_Complete.html index.html
   ```

2. **Upload to Netlify**:
   - Go to Netlify dashboard
   - Drag and drop the entire project folder
   - Site will be live immediately

---

## ⚡ Vercel Deployment (Backup)

### Quick Deploy
1. **Connect Repository**:
   - Sign up/Login to [Vercel](https://vercel.com)
   - Click "Import Project"
   - Choose GitHub integration

2. **Configure Project**:
   ```
   Framework Preset: Other
   Root Directory: ./
   Build Command: echo "Static site"
   Output Directory: ./
   ```

3. **Deploy**:
   - Vercel auto-deploys on git push
   - URL: `regression-tlm.vercel.app`

### Custom Domain
1. Go to Vercel project settings
2. Add custom domain
3. Configure DNS records as instructed

---

## 🖥️ Local Development Server

### Using Python (Simple)
```bash
# Python 3
python -m http.server 8000

# Python 2
python -m SimpleHTTPServer 8000

# Access at: http://localhost:8000
```

### Using Node.js (Advanced)
```bash
# Install serve globally
npm install -g serve

# Serve the directory
serve .

# Access at: http://localhost:5000
```

### Using PHP (if available)
```bash
# Start PHP server
php -S localhost:8000

# Access at: http://localhost:8000
```

---

## 📦 Manual File Distribution

### ZIP Archive Creation
```bash
# Create distribution archive
zip -r regression-tlm-v1.0.0.zip \
    Regression_TLM_Complete.html \
    *.csv \
    README.md \
    LICENSE \
    docs/

# Or tar.gz for Linux/Mac
tar -czf regression-tlm-v1.0.0.tar.gz \
    Regression_TLM_Complete.html \
    *.csv \
    README.md \
    LICENSE \
    docs/
```

### File Structure for Distribution
```
regression-tlm/
├── 📄 Regression_TLM_Complete.html    # Main TLM file
├── 📄 README.md                        # Documentation
├── 📄 LICENSE                          # License
├── 📁 docs/                           # Additional docs
│   ├── 📄 publishing_guide.md
│   ├── 📄 deployment_guide.md
│   └── 📄 contributing.md
└── 📁 datasets/                       # CSV files
    ├── 📄 simple_linear_data.csv
    ├── 📄 multiple_linear_data.csv
    └── ...
```

---

## 🏫 Institutional LMS Integration

### Moodle Integration
1. **Create SCORM Package** (if needed):
   ```bash
   # Use SCORM wrapper if required
   # Or upload HTML directly as web page resource
   ```

2. **Upload to Moodle**:
   - Course Administration → Files
   - Upload `Regression_TLM_Complete.html`
   - Create URL resource pointing to uploaded file

### Canvas Integration
1. **Upload Files**:
   - Go to course Files
   - Upload HTML and CSV files

2. **Create Module**:
   - Add External URL or File resource
   - Link to uploaded TLM

### Google Classroom
1. **Upload to Google Drive**:
   - Create folder: "Regression Methods TLM"
   - Upload all files

2. **Share with Class**:
   - Create assignment or material
   - Attach Drive folder link

---

## 🔧 Build Optimization

### HTML Minification
```bash
# Install html-minifier
npm install -g html-minifier

# Minify HTML
html-minifier \
  --input-dir . \
  --output-dir ./dist \
  --file-ext html \
  --collapse-whitespace \
  --remove-comments \
  --minify-css true \
  --minify-js true \
  Regression_TLM_Complete.html
```

### Asset Optimization
```bash
# Compress CSV files (if large)
gzip *.csv

# Create optimized distribution
mkdir dist
cp Regression_TLM_Complete.html dist/index.html
cp *.csv.gz dist/
cp README.md dist/
cp LICENSE dist/
```

---

## 🌐 CDN Distribution

### jsDelivr CDN
The TLM uses jsDelivr for Bootstrap and Chart.js. For custom hosting:

```html
<!-- Instead of CDN links, host locally or use -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
```

### Offline Usage
For offline deployment, download and host dependencies locally:

```bash
# Download Bootstrap
wget https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css
wget https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js

# Download Chart.js
wget https://cdn.jsdelivr.net/npm/chart.js/dist/chart.umd.js

# Update HTML to use local files
sed -i 's|https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css|bootstrap.min.css|g' Regression_TLM_Complete.html
```

---

## 📊 Analytics Integration

### Google Analytics
1. **Create GA4 Property**:
   - Go to [Google Analytics](https://analytics.google.com)
   - Create new GA4 property

2. **Add Tracking Code**:
   ```html
   <!-- Add to <head> section -->
   <script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
   <script>
     window.dataLayer = window.dataLayer || [];
     function gtag(){dataLayer.push(arguments);}
     gtag('js', new Date());
     gtag('config', 'GA_MEASUREMENT_ID');
   </script>
   ```

### Custom Analytics
For privacy-focused analytics, consider:
- Plausible Analytics
- Fathom Analytics
- Simple Analytics

---

## 🔒 Security Considerations

### Content Security Policy
```html
<!-- Add to <head> for enhanced security -->
<meta http-equiv="Content-Security-Policy" content="
  default-src 'self';
  script-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net;
  style-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net;
  img-src 'self' data:;
">
```

### HTTPS Enforcement
All deployment platforms (GitHub Pages, Netlify, Vercel) provide HTTPS by default.

### File Permissions
```bash
# Set proper permissions for web server
chmod 644 *.html *.csv
chmod 755 .
```

---

## 🧪 Testing Deployment

### Automated Testing
```bash
# Run validation suite
npm run validate

# Test HTML validity
html-validate Regression_TLM_Complete.html

# Test links
linkchecker Regression_TLM_Complete.html --check-extern=0
```

### Manual Testing Checklist
- [ ] HTML loads without errors
- [ ] All charts render correctly
- [ ] Accordion sections expand/collapse
- [ ] Tables display properly
- [ ] Links work (internal/external)
- [ ] Responsive design on mobile
- [ ] Print-friendly layout works
- [ ] Offline functionality (if applicable)

### Cross-Browser Testing
Test on:
- [ ] Chrome/Chromium
- [ ] Firefox
- [ ] Safari
- [ ] Edge
- [ ] Mobile browsers (iOS Safari, Chrome Mobile)

---

## 🚨 Troubleshooting

### Common Issues

#### Charts Not Loading
```javascript
// Check console for errors
// Ensure Chart.js is loaded before chart creation
// Verify data format matches Chart.js requirements
```

#### Links Broken
```bash
# Check relative vs absolute paths
find . -name "*.html" -exec grep -l "href=" {} \;
```

#### Mobile Responsiveness Issues
```css
/* Check Bootstrap classes */
/* Test with browser dev tools */
/* Verify viewport meta tag */
```

#### Deployment Failures
```bash
# Check GitHub Actions logs
# Verify build commands
# Check file permissions
# Validate HTML syntax
```

---

## 📈 Performance Monitoring

### Page Speed Insights
- Use [Google PageSpeed Insights](https://pagespeed.web.dev/)
- Target scores: >90 for both mobile and desktop

### Core Web Vitals
Monitor:
- **LCP** (Largest Contentful Paint): <2.5s
- **FID** (First Input Delay): <100ms
- **CLS** (Cumulative Layout Shift): <0.1

### Optimization Tips
```html
<!-- Add preload for critical resources -->
<link rel="preload" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" as="style">

<!-- Optimize images (if any) -->
<img src="chart.png" alt="Chart" loading="lazy">
```

---

## 🔄 Update Deployment

### Rolling Updates
```bash
# Make changes locally
git add .
git commit -m "Update content"
git push origin main

# GitHub Actions will auto-deploy
# Check deployment status in Actions tab
```

### Version Tagging
```bash
# Create version tag
git tag v1.1.0
git push origin v1.1.0

# GitHub Actions will create release
```

### Rollback Strategy
```bash
# If deployment fails, rollback to previous commit
git log --oneline
git revert HEAD
git push origin main
```

---

## 📞 Support & Contact

### Deployment Issues
- **GitHub Issues**: [Report deployment problems](https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD/issues)
- **Documentation**: Check this guide and CI/CD logs
- **Community**: Post in GitHub Discussions

### Technical Support
**Dr. Siddalingaiah H S**
- Email: hssling@yahoo.com
- Phone: +91-8941087719

---

*This deployment guide ensures reliable and scalable distribution of the Regression Methods TLM across various platforms and environments.*
