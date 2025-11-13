# 📊 Regression Methods Teaching Learning Material (TLM) for MBBS & MD Students

[![GitHub Pages](https://img.shields.io/badge/GitHub%20Pages-Deployed-brightgreen)](https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub issues](https://img.shields.io/github/issues/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD)](https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD/issues)
[![GitHub stars](https://img.shields.io/github/stars/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD)](https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD/stargazers)

## 🎓 Overview

A comprehensive, interactive Teaching Learning Material (TLM) on **Regression Methods** designed specifically for **MBBS and MD students**. This interactive web-based resource covers all major regression techniques with practical examples, step-by-step procedures, and software implementations.

### 👨‍⚕️ Author
**Dr. Siddalingaiah H S**  
Professor, Department of Community Medicine  
SIMSRH, Tumkur  
📧 hssling@yahoo.com  
📱 +91-8941087719

## 📚 Covered Regression Methods

| Method | Description | Use Case |
|--------|-------------|----------|
| **1. Simple Linear Regression** | Y = β₀ + β₁X + ε | Continuous outcomes, linear relationships |
| **2. Multiple Linear Regression** | Y = β₀ + β₁X₁ + β₂X₂ + ... + ε | Multiple predictors, confounding control |
| **3. Logistic Regression** | log(odds) = β₀ + β₁X | Binary outcomes (disease/no disease) |
| **4. Multinomial Logistic Regression** | Multiple categories comparison | Nominal outcomes (>2 unordered categories) |
| **5. Ordinal Logistic Regression** | Ordered categorical outcomes | Severity levels (Mild/Moderate/Severe) |
| **6. Poisson Regression** | Count data modeling | Event counts, rates |
| **7. Negative Binomial Regression** | Overdispersed count data | Disease episodes, accident counts |
| **8. Cox Regression** | Survival analysis | Time-to-event data |
| **9. Mixed Models** | Longitudinal/clustered data | Repeated measures, hierarchical data |
| **10. GEE** | Population-averaged effects | Clustered binary/count outcomes |

## ✨ Features

### 🎯 Educational Features
- **Interactive Visualizations**: Charts.js-powered interactive graphs and plots
- **Step-by-Step Procedures**: Detailed analysis workflows for each method
- **Software Implementations**: Code examples in R, Stata, SPSS, Python, Excel, EpiInfo
- **Dummy Datasets**: Realistic sample data for hands-on practice
- **Clinical Examples**: Medical scenarios and interpretations
- **Assessment Questions**: Interactive questions for self-testing

### 🛠️ Technical Features
- **Responsive Design**: Bootstrap 5 for mobile-friendly interface
- **Accordion Layout**: Organized content sections for easy navigation
- **Search Functionality**: Quick access to specific methods
- **Print-Friendly**: Optimized for printing and offline use
- **Cross-Browser Compatible**: Works on all modern browsers

## 🚀 Quick Start

### Online Access
Visit the live interactive TLM at: [https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/](https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/)

### Local Setup
```bash
# Clone the repository
git clone https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD.git

# Navigate to project directory
cd Regression_Methods_Teaching_Learning_Material_MBBS_MD

# Open in browser
open Regression_TLM_Complete.html
```

## 📖 Usage Guide

### For Students
1. **Start with Overview**: Read the learning objectives and method selection guide
2. **Choose Method**: Use the accordion navigation to select specific regression methods
3. **Learn Concepts**: Study the concept boxes and working principles
4. **Follow Steps**: Use the step-by-step procedures for analysis
5. **Practice**: Try the software implementations with provided datasets
6. **Test Knowledge**: Answer the interactive questions

### For Educators
1. **Assign Sections**: Direct students to specific methods based on curriculum
2. **Supplement Teaching**: Use as visual aids during lectures
3. **Assessment**: Use interactive questions for formative assessment
4. **Practical Sessions**: Guide students through software implementations

## 🗂️ Project Structure

```
Regression_Methods_Teaching_Learning_Material_MBBS_MD/
├── 📄 Regression_TLM_Complete.html          # Main interactive TLM
├── 📄 README.md                              # This documentation
├── 📄 LICENSE                                # MIT License
├── 📄 .gitignore                            # Git ignore rules
├── 📁 .github/
│   ├── 📁 workflows/                        # GitHub Actions CI/CD
│   └── 📄 FUNDING.yml                       # GitHub Sponsors
├── 📁 datasets/                             # Sample datasets (CSV)
│   ├── 📄 simple_linear_data.csv
│   ├── 📄 multiple_linear_data.csv
│   ├── 📄 logistic_data.csv
│   └── ...
├── 📁 docs/                                 # Additional documentation
│   ├── 📄 publishing_guide.md
│   ├── 📄 deployment_guide.md
│   └── 📄 contributing.md
└── 📁 scripts/                              # Utility scripts
    ├── 📄 deploy.sh                         # Deployment script
    └── 📄 validate_html.sh                  # HTML validation
```

## 🛠️ Software Requirements

### For Viewing
- Modern web browser (Chrome, Firefox, Safari, Edge)
- Internet connection (for CDN resources)
- JavaScript enabled

### For Development
- Git
- Text editor (VS Code recommended)
- Node.js (for validation scripts)
- Python (for data processing scripts)

## 📊 Datasets Included

All datasets are synthetic but realistic medical scenarios:

| Dataset | Variables | Sample Size | Description |
|---------|-----------|-------------|-------------|
| Age & Blood Pressure | Age, BP | 50 | Linear regression example |
| BMI Prediction | Age, Gender, Exercise, BMI | 100 | Multiple regression |
| Heart Disease | Age, Smoking, Cholesterol, Disease | 200 | Logistic regression |
| Treatment Response | Age, Treatment, Response | 150 | Multinomial regression |
| Disease Severity | Age, Duration, Severity | 200 | Ordinal regression |
| Hospital Admissions | Age, Comorbidity, Admissions | 150 | Poisson regression |
| Disease Episodes | Age, Exposure, Episodes | 120 | Negative binomial |
| Cancer Survival | Time, Status, Age, Treatment | 120 | Cox regression |
| BMI Trajectories | Subject, Time, BMI, Intervention | 12 | Mixed models |
| Dental Caries | Child, Time, Caries, Fluoride | 12 | GEE analysis |

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guide](docs/contributing.md) for details.

### Ways to Contribute
- 🐛 **Report Issues**: Found a bug? [Open an issue](https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD/issues)
- 📝 **Content Improvements**: Suggest better explanations or examples
- 🌐 **Translations**: Help translate to other languages
- 📊 **New Datasets**: Add more realistic medical examples
- 🎨 **UI/UX**: Improve the interface and user experience

### Development Setup
```bash
# Fork and clone
git clone https://github.com/YOUR_USERNAME/Regression_Methods_Teaching_Learning_Material_MBBS_MD.git

# Install dependencies
npm install

# Run validation
npm run validate

# Start development server
npm run dev
```

## 📜 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Bootstrap Team** for the responsive framework
- **Chart.js** for interactive visualizations
- **Font Awesome** for icons
- **Medical educators** who provided feedback and validation
- **Open source community** for tools and inspiration

## 📞 Contact & Support

### Primary Contact
**Dr. Siddalingaiah H S**  
📧 hssling@yahoo.com  
📱 +91-8941087719  
🏥 SIMSRH, Tumkur

### Technical Support
- 📧 [GitHub Issues](https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD/issues)
- 📖 [Documentation](https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/docs/)

## 🌟 Impact & Reach

### Target Audience
- **MBBS Students**: Undergraduate medical students
- **MD Students**: Postgraduate medical students
- **Medical Educators**: Faculty and professors
- **Healthcare Researchers**: Those learning statistical methods
- **Public Health Professionals**: Epidemiology and biostatistics learners

### Educational Value
- **Self-paced Learning**: Study at your own pace
- **Visual Learning**: Interactive charts and diagrams
- **Practical Application**: Real medical scenarios
- **Software Skills**: Multiple statistical software exposure
- **Clinical Relevance**: Medical examples throughout

## 🚀 Deployment & Publishing

This TLM is deployed on multiple platforms for maximum accessibility:

### 🌐 Web Platforms
- **GitHub Pages**: [Primary deployment](https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/)
- **Netlify**: [Mirror site](https://regression-tlm.netlify.app/)
- **Vercel**: [Backup deployment](https://regression-tlm.vercel.app/)

### 📚 Academic Platforms
- **Zenodo**: DOI-minted archived version
- **Figshare**: Research data sharing
- **ResearchGate**: Academic networking

### 🏥 Medical Education Platforms
- **MedEdPORTAL**: Peer-reviewed medical education resources
- **AAMC MedEdPORTAL**: National repository
- **MERLOT**: Multimedia educational resources

### 📱 Social & Professional Networks
- **LinkedIn**: Professional networking
- **ResearchGate**: Academic collaboration
- **Academia.edu**: Academic sharing
- **Reddit**: r/medicaleducation, r/statistics, r/medicine

## 📈 Analytics & Usage

### Usage Statistics
- **Page Views**: Tracked via Google Analytics
- **User Demographics**: Geographic and institutional data
- **Popular Sections**: Most accessed regression methods
- **Device Types**: Mobile vs desktop usage

### Feedback Collection
- **GitHub Issues**: Technical feedback and bug reports
- **Google Forms**: User satisfaction surveys
- **Direct Email**: Personalized feedback and suggestions

## 🔄 Version History

### v1.0.0 (Current)
- ✅ Complete interactive TLM with 10 regression methods
- ✅ Bootstrap 5 responsive design
- ✅ Chart.js visualizations
- ✅ Sample datasets and software code
- ✅ GitHub Pages deployment
- ✅ Comprehensive documentation

### Future Releases
- 🌐 Multi-language support
- 📱 Mobile app version
- 🎥 Video tutorials
- 📊 Advanced statistical methods
- 🤖 Interactive quizzes with scoring

---

## 🎯 Mission Statement

*"To democratize statistical education in medicine by providing free, comprehensive, and interactive learning resources that bridge the gap between theoretical statistics and clinical application."*

---

<div align="center">

**⭐ If this TLM helps your learning or teaching, please give it a star!**

[🌐 Live Demo](https://hssling.github.io/Regression_Methods_Teaching_Learning_Material_MBBS_MD/) • [📧 Contact Author](mailto:hssling@yahoo.com) • [🐛 Report Issues](https://github.com/hssling/Regression_Methods_Teaching_Learning_Material_MBBS_MD/issues)

</div>
