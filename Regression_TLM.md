# Teaching Learning Material: Regression Methods Made Easy

## Introduction

This Teaching Learning Material (TLM) is designed for MBBS and Postgraduate students to understand regression methods in a practical, easy-to-follow manner. Regression analysis is a statistical technique used to model the relationship between a dependent variable (outcome) and one or more independent variables (predictors).

Based on the outcome variable type, different regression models are used:

- **Continuous outcome**: Linear Regression / Mixed Models
- **Binary outcome**: Logistic Regression
- **Nominal outcome (>2 unordered categories)**: Multinomial Logistic Regression
- **Ordinal outcome (>2 ordered categories)**: Ordinal Logistic Regression
- **Count outcome**: Poisson Regression / Negative Binomial Regression
- **Time-to-event outcome**: Cox Regression
- **Clustered/Repeated measures**: Mixed Models / GEE

Each section below covers one regression method with:
- **Concept**: What it is and when to use it
- **Working Principles**: How it works mathematically
- **Procedure**: Step-by-step guide to perform and interpret
- **Interactive Elements**: Questions and examples
- **Dummy Dataset**: Sample data for practice
- **Software Instructions**: Code for R, Stata, SPSS, Python, Excel, EpiInfo

---

## 1. Simple Linear Regression

### Concept
Simple Linear Regression models the relationship between one continuous dependent variable (Y) and one independent variable (X). It assumes a straight-line relationship: Y = a + bX + error.

**When to use**: Predict a continuous outcome based on one predictor, e.g., predicting blood pressure from age.

**Assumptions**:
- Linearity
- Independence of errors
- Homoscedasticity (constant variance)
- Normality of residuals

### Working Principles
The model estimates:
- **Intercept (a)**: Value of Y when X=0
- **Slope (b)**: Change in Y for one unit increase in X
- **R²**: Proportion of variance in Y explained by X

Mathematically: Yᵢ = β₀ + β₁Xᵢ + εᵢ

### Procedure
1. Collect data with continuous Y and X
2. Check assumptions (scatter plot for linearity, residual plots)
3. Fit the model: Y ~ X
4. Interpret coefficients and R²
5. Validate model fit

### Interpretation
- β₁ > 0: Positive association
- β₁ < 0: Negative association
- p-value < 0.05: Statistically significant
- R² close to 1: Good fit

**Interactive Question**: If age increases by 10 years, and slope is 2 mmHg/year, what happens to blood pressure?

### Dummy Dataset
| Age (X) | Blood Pressure (Y) |
|---------|-------------------|
| 25      | 120               |
| 30      | 125               |
| 35      | 130               |
| 40      | 135               |
| 45      | 140               |
| 50      | 145               |
| 55      | 150               |
| 60      | 155               |

### Software Instructions

#### R
```r
data <- read.csv("simple_linear_data.csv")
model <- lm(Blood_Pressure ~ Age, data = data)
summary(model)
plot(data$Age, data$Blood_Pressure)
abline(model)
```

#### Python
```python
import pandas as pd
import statsmodels.api as sm

data = pd.read_csv("simple_linear_data.csv")
X = sm.add_constant(data['Age'])
model = sm.OLS(data['Blood_Pressure'], X).fit()
print(model.summary())
```

#### Stata
```
use simple_linear_data.dta
regress Blood_Pressure Age
```

#### SPSS
- Import data
- Analyze > Regression > Linear
- Dependent: Blood_Pressure, Independent: Age

#### Excel
- Use LINEST function or Regression tool in Data Analysis add-in
- Formula: =LINEST(Y_range, X_range, TRUE, TRUE)

#### EpiInfo
- Import data
- Statistics > Regression > Linear Regression
- Outcome: Blood_Pressure, Predictor: Age

---

## 2. Multiple Linear Regression

### Concept
Extends simple linear regression to multiple predictors. Controls for confounding and improves prediction.

**When to use**: Predict continuous outcome with multiple factors, e.g., BMI from age, gender, exercise.

### Working Principles
Y = β₀ + β₁X₁ + β₂X₂ + ... + βₖXₖ + ε

Adjusted R² accounts for number of predictors.

### Procedure
1. Include all relevant predictors
2. Check multicollinearity (VIF < 10)
3. Fit model
4. Interpret adjusted coefficients

### Interpretation
Coefficients show effect holding other variables constant.

**Interactive Question**: If adding gender reduces age coefficient, what does it indicate?

### Dummy Dataset
| Age | Gender (0=F,1=M) | Exercise_hours | BMI |
|-----|------------------|----------------|-----|
| 25  | 0                | 2              | 22  |
| 30  | 1                | 1              | 24  |
| 35  | 0                | 3              | 21  |
| 40  | 1                | 0              | 26  |
| 45  | 0                | 4              | 20  |

### Software Instructions

#### R
```r
data <- read.csv("multiple_linear_data.csv")
model <- lm(BMI ~ Age + Gender + Exercise_hours, data = data)
summary(model)
```

#### Python
```python
import pandas as pd
import statsmodels.api as sm

data = pd.read_csv("multiple_linear_data.csv")
X = data[['Age', 'Gender', 'Exercise_hours']]
model = sm.OLS(data['BMI'], sm.add_constant(X)).fit()
print(model.summary())
```

#### Stata
```
use multiple_linear_data.dta
regress BMI Age Gender Exercise_hours
```

#### SPSS
- Import multiple_linear_data.csv
- Analyze > Regression > Linear
- Add multiple independents

#### Excel
- Import multiple_linear_data.csv
- Use multiple regression in Analysis ToolPak

#### EpiInfo
- Import multiple_linear_data.csv
- Statistics > Regression > Multiple Linear Regression

---

## 3. Logistic Regression

### Concept
Models binary outcome (0/1) using odds ratio. Used for case-control studies.

**When to use**: Predict probability of disease (yes/no) from risk factors.

### Working Principles
log(odds) = β₀ + β₁X₁ + ...

Odds Ratio = exp(β₁)

### Procedure
1. Binary outcome
2. Fit model
3. Check Hosmer-Lemeshow test
4. ROC curve for discrimination

### Interpretation
OR > 1: Increased odds
OR < 1: Decreased odds

**Interactive Question**: If OR=2 for smoking, what does it mean?

### Dummy Dataset
| Smoking (0=No,1=Yes) | Age | Disease (0=No,1=Yes) |
|----------------------|-----|----------------------|
| 0                    | 25  | 0                    |
| 1                    | 30  | 1                    |
| 0                    | 35  | 0                    |
| 1                    | 40  | 1                    |
| 1                    | 45  | 1                    |

### Software Instructions

#### R
```r
data <- read.csv("logistic_data.csv")
model <- glm(Disease ~ Smoking + Age, family = binomial, data = data)
summary(model)
exp(coef(model))  # Odds ratios
```

#### Python
```python
import pandas as pd
import statsmodels.api as sm

data = pd.read_csv("logistic_data.csv")
model = sm.Logit(data['Disease'], sm.add_constant(data[['Smoking', 'Age']])).fit()
print(model.summary())
```

#### Stata
```
use logistic_data.dta
logit Disease Smoking Age
```

#### SPSS
- Import logistic_data.csv
- Analyze > Regression > Binary Logistic

#### Excel
- Import logistic_data.csv
- Use logistic regression add-in or solver

#### EpiInfo
- Import logistic_data.csv
- Statistics > Regression > Logistic Regression

---

## 4. Multinomial Logistic Regression

### Concept
For nominal outcomes with >2 categories. Compares each category to reference.

**When to use**: Multiple unordered outcomes, e.g., treatment response (good/fair/poor).

### Working Principles
Relative Risk Ratios for each category vs reference.

### Procedure
Similar to logistic, but multinomial link.

### Interpretation
RRR > 1: Higher risk for that category.

### Dummy Dataset
| Age | Treatment | Response (0=Good,1=Fair,2=Poor) |
|-----|-----------|-------------------------------|
| 25  | 0         | 0                             |
| 30  | 1         | 1                             |
| 35  | 0         | 0                             |
| 40  | 1         | 2                             |

### Software Instructions

#### R
```r
data <- read.csv("multinomial_data.csv")
library(nnet)
model <- multinom(Response ~ Age + Treatment, data = data)
```

#### Python
```python
import pandas as pd
from statsmodels.discrete.discrete_model import MNLogit

data = pd.read_csv("multinomial_data.csv")
model = MNLogit(data['Response'], sm.add_constant(data[['Age', 'Treatment']])).fit()
```

#### Stata
```
use multinomial_data.dta
mlogit Response Age Treatment
```

#### SPSS
- Import multinomial_data.csv
- Analyze > Regression > Multinomial Logistic

#### Excel
- Limited support, use R/Python

#### EpiInfo
- Not directly supported, use R

---

## 5. Ordinal Logistic Regression

### Concept
For ordered categorical outcomes. Assumes proportional odds.

**When to use**: Severity scores (mild/moderate/severe).

### Working Principles
Common OR across categories.

### Procedure
Check proportional odds assumption.

### Interpretation
OR applies to cumulative probabilities.

### Dummy Dataset
| Age | Severity (1=Mild,2=Mod,3=Sev) |
|-----|-------------------------------|
| 25  | 1                             |
| 30  | 2                             |
| 35  | 3                             |

### Software Instructions

#### R
```r
data <- read.csv("ordinal_data.csv")
library(MASS)
model <- polr(as.factor(Severity) ~ Age, data = data)
```

#### Python
```python
import pandas as pd
from statsmodels.miscmodels.ordinal_model import OrderedModel

data = pd.read_csv("ordinal_data.csv")
model = OrderedModel(data['Severity'], data[['Age']], distr='logit')
```

#### Stata
```
use ordinal_data.dta
ologit Severity Age
```

#### SPSS
- Import ordinal_data.csv
- Analyze > Regression > Ordinal

#### Excel
- Use R/Python

#### EpiInfo
- Use R

---

## 6. Poisson Regression

### Concept
For count outcomes. Models incidence rates.

**When to use**: Number of events, e.g., hospital admissions.

### Working Principles
log(λ) = β₀ + β₁X

IRR = exp(β₁)

### Procedure
Check overdispersion.

### Interpretation
IRR > 1: Increased rate.

### Dummy Dataset
| Age | Events |
|-----|--------|
| 25  | 1      |
| 30  | 2      |
| 35  | 3      |

### Software Instructions

#### R
```r
data <- read.csv("poisson_data.csv")
model <- glm(Events ~ Age, family = poisson, data = data)
```

#### Python
```python
import pandas as pd
import statsmodels.api as sm

data = pd.read_csv("poisson_data.csv")
model = sm.Poisson(data['Events'], sm.add_constant(data['Age'])).fit()
```

#### Stata
```
use poisson_data.dta
poisson Events Age
```

#### SPSS
- Import poisson_data.csv
- Analyze > Regression > Poisson

#### Excel
- Use R/Python

#### EpiInfo
- Import poisson_data.csv
- Statistics > Regression > Poisson

---

## 7. Negative Binomial Regression

### Concept
Handles overdispersed counts.

**When to use**: When Poisson shows overdispersion.

### Working Principles
Similar to Poisson but with extra variance parameter.

### Procedure
Use when Poisson deviance/df > 1.

### Interpretation
Similar to Poisson.

### Dummy Dataset
Same as Poisson, but with more variation.

### Software Instructions

#### R
```r
data <- read.csv("negative_binomial_data.csv")
library(MASS)
model <- glm.nb(Events ~ Age, data = data)
```

#### Python
```python
import pandas as pd
from statsmodels.discrete.discrete_model import NegativeBinomial

data = pd.read_csv("negative_binomial_data.csv")
model = NegativeBinomial(data['Events'], sm.add_constant(data['Age'])).fit()
```

#### Stata
```
use negative_binomial_data.dta
nbreg Events Age
```

#### SPSS
- Import negative_binomial_data.csv
- Analyze > Regression > Negative Binomial

#### Excel
- Use R/Python

#### EpiInfo
- Use R

---

## 8. Cox Regression

### Concept
For time-to-event data. Models hazard ratios.

**When to use**: Survival analysis, e.g., time to death.

### Working Principles
h(t) = h₀(t) * exp(βX)

HR = exp(β)

### Procedure
Check proportional hazards.

### Interpretation
HR > 1: Increased hazard.

### Dummy Dataset
| Time | Status (0=Censored,1=Event) | Age |
|------|-----------------------------|-----|
| 10   | 1                           | 25  |
| 20   | 0                           | 30  |
| 30   | 1                           | 35  |

### Software Instructions

#### R
```r
data <- read.csv("cox_data.csv")
library(survival)
model <- coxph(Surv(Time, Status) ~ Age, data = data)
```

#### Python
```python
import pandas as pd
from lifelines import CoxPHFitter

data = pd.read_csv("cox_data.csv")
cph = CoxPHFitter()
cph.fit(data, duration_col='Time', event_col='Status')
```

#### Stata
```
use cox_data.dta
stset Time, failure(Status)
stcox Age
```

#### SPSS
- Import cox_data.csv
- Analyze > Survival > Cox Regression

#### Excel
- Use R/Python

#### EpiInfo
- Use R

---

## 9. Mixed Models

### Concept
For clustered/longitudinal data. Accounts for correlation.

**When to use**: Repeated measures, hierarchical data.

### Working Principles
Includes random effects.

### Procedure
Specify random intercepts/slopes.

### Interpretation
Fixed effects similar to linear.

### Dummy Dataset
Longitudinal BMI data with clusters.

### Software Instructions

#### R
```r
data <- read.csv("mixed_models_data.csv")
library(lme4)
model <- lmer(BMI ~ Time + (1|Subject), data = data)
```

#### Python
```python
import pandas as pd
from statsmodels.regression.mixed_linear_model import MixedLM

data = pd.read_csv("mixed_models_data.csv")
model = MixedLM(data['BMI'], data[['Time']], groups=data['Subject'])
```

#### Stata
```
use mixed_models_data.dta
mixed BMI Time || Subject:
```

#### SPSS
- Import mixed_models_data.csv
- Analyze > Mixed Models > Linear

#### Excel
- Use R/Python

#### EpiInfo
- Use R

---

## 10. Generalized Estimating Equations (GEE)

### Concept
For clustered binary/count data. Population-averaged.

**When to use**: Longitudinal trials.

### Working Principles
Uses working correlation structure.

### Procedure
Specify correlation (exchangeable, AR-1).

### Interpretation
Population OR/IRR.

### Dummy Dataset
Clustered binary outcomes.

### Software Instructions

#### R
```r
data <- read.csv("gee_data.csv")
library(geepack)
model <- geeglm(Outcome ~ Predictor, id = Cluster, data = data, family = binomial)
```

#### Python
```python
import pandas as pd
from statsmodels.genmod.generalized_estimating_equations import GEE

data = pd.read_csv("gee_data.csv")
model = GEE(data['Outcome'], data[['Predictor']], groups=data['Cluster'], family=sm.families.Binomial())
```

#### Stata
```
use gee_data.dta
xtgee Outcome Predictor, family(binomial) link(logit) corr(exchangeable)
```

#### SPSS
- Import gee_data.csv
- Analyze > Generalized Estimating Equations

#### Excel
- Use R/Python

#### EpiInfo
- Use R

---

## Confounding and Interaction

- **Confounding**: Control via design (RRM) or analysis (SSM)
- **Interaction**: Detect via stratified analysis or product terms. Report separately.

## Model Building Tips

- Start univariable → multivariable
- Include clinical predictors
- Check VIF for multicollinearity
- Validate fit (residuals, AUC, etc.)

## Sample Size

- ≥10 events per predictor for logistic/Cox
- Enough observations for linear

Compiled for educational purposes.
