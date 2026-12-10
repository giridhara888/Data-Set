# FormPilot ✈️
### Intelligent Form Filling & Personal Information Automation Platform

FormPilot is a production-grade personal information management and intelligent form-filling platform. Users securely store and verify their personal, educational, address, and career information once in their verified **Vault**, upload resumes and certificates with **OCR text extraction** (powered by Apache PDFBox and Tesseract OCR), and automatically detect and autofill online application forms via a Manifest V3 **Chrome Browser Extension**.

---

## 🌟 Key Features

1. **User Authentication & Security**
   - JWT-based authentication with BCrypt password hashing.
   - User-isolated data access (all repository operations enforce strict user ownership).
   - Cross-Origin Resource Sharing (CORS) configured for both the web app and Chrome extension (`chrome-extension://*`).

2. **Personal Information Vault (7 Comprehensive Modules)**
   - **Personal Profile**: Name, DOB, Gender, Phone, Nationality, Bio, Social Links (LinkedIn, GitHub, Portfolio).
   - **Addresses**: Multiple residential, permanent, and mailing addresses.
   - **Education History**: Multiple degrees, colleges/universities, branches, graduation years, CGPA/percentages.
   - **Work Experience**: Past & current companies, job titles, employment types, dates, and responsibilities.
   - **Skills**: Categorized technical and soft skills with proficiency ratings.
   - **Projects**: Project titles, technologies used, descriptions, repository, and live links.
   - **Certifications**: Issuing organizations, issue dates, credential IDs, and URLs.

3. **Document Management & OCR Extraction Pipeline**
   - Secure document upload (PDF, PNG, JPG) with 15MB file size limit.
   - Files stored with unique UUIDs outside publicly accessible directories.
   - **Apache PDFBox** digital text parsing + **Tesseract OCR** fallback for scanned images and paper documents.
   - Heuristic extraction of candidate details (emails, phone numbers, universities, skills, degrees).
   - Side-by-side **OCR Review and Verification** interface before merging extracted data into the profile vault.

4. **Intelligent Rule-Based Form Mapping Engine**
   - 24+ semantic match rules across labels, input names, IDs, placeholders, and types.
   - Match confidence scoring (from 0.0 to 1.0) with strict data-type adherence.
   - Audit trail of autofill sessions (`AutofillSession` and `AutofillFieldMapping`).

5. **Application Tracker**
   - Track submitted job & internship applications with statuses: `SAVED`, `APPLIED`, `UNDER_REVIEW`, `INTERVIEW`, `SELECTED`, `REJECTED`.
   - Record applied dates, company notes, salary expectations, and interview dates.
   - Dynamic dashboard overview metrics and stage counters.

6. **Chrome Browser Extension (Manifest V3)**
   - Content script with DOM inspection, field label association, and synthetic input event triggering (`input`, `change`, `blur`).
   - Interactive popup: login, form analysis preview with field mappings, confidence badges, and one-click autofill.
   - Visual highlighting of matched fields on the active webpage.

---

## 🏗️ Technology Stack

| Layer | Technologies |
|---|---|
| **Backend** | Java 21 / 25, Spring Boot 3.4.0, Spring Security, Spring Data JPA, Hibernate, JJWT 0.12.6, Bean Validation |
| **Database** | MySQL 8 (Production profile) / H2 in-memory/file mode (Development profile) |
| **Document Processing**| Apache PDFBox 3.0.3, Tess4J 5.12.0 (Tesseract OCR) |
| **Frontend** | Semantic HTML5, Modern CSS3 Design System, Vanilla JavaScript (ES6+), Fetch API Client |
| **Browser Extension** | Google Chrome Extension (Manifest V3), Service Worker, Content Scripts, Chrome Storage API |

---

## 📁 Repository Structure

```
d:\FormPilot\
├── backend/
│   ├── src/main/java/com/formpilot/
│   │   ├── config/          # Security, Web MVC, Swagger configurations
│   │   ├── controller/      # REST API Controllers (Auth, Profile, Documents, Form, Application, Health)
│   │   ├── dto/             # Request & Response Data Transfer Objects
│   │   ├── entity/          # JPA Entities (User, Profile, Address, Education, Experience, Document, Application, etc.)
│   │   ├── exception/       # Global exception handlers & custom exceptions
│   │   ├── repository/      # Spring Data JPA Repositories
│   │   ├── security/        # JWT filter, UserPrincipal, UserDetailsService
│   │   └── service/         # Business logic (Auth, Profile, Document, OCR, FormMapping, Application)
│   ├── src/main/resources/
│   │   ├── application.yml
│   │   ├── application-dev.yml     # H2 database profile
│   │   └── application-mysql.yml   # MySQL production profile
│   └── pom.xml
├── frontend/
│   ├── css/styles.css       # Unified design system & responsive styling
│   ├── js/
│   │   ├── api.js           # Centralized API fetch wrapper with JWT management
│   │   ├── auth.js          # Authentication handlers
│   │   ├── dashboard.js     # Vault completeness calculator & metric cards
│   │   ├── profile.js       # 7-tab vault CRUD handlers & modals
│   │   ├── documents.js     # Upload, document list, and OCR trigger
│   │   ├── ocr-review.js    # Side-by-side OCR review & vault merge
│   │   ├── applications.js  # Application tracker & status management
│   │   └── settings.js      # User preferences & JSON vault export
│   ├── index.html           # Landing page
│   ├── login.html           # Sign In / Sign Up portal
│   ├── dashboard.html       # Analytics & action center
│   ├── profile.html         # Personal Information Vault
│   ├── documents.html       # Document Uploads & OCR
│   ├── ocr-review.html      # OCR Review & Verification
│   ├── applications.html   # Job Application Tracker
│   ├── settings.html        # Account & Autofill Settings
│   └── sample-form.html     # Testbed form for Chrome Extension testing
├── extension/
│   ├── manifest.json        # Chrome Extension Manifest V3
│   ├── icons/               # 16px, 48px, 128px extension icons
│   ├── popup/
│   │   ├── popup.html       # Extension UI
│   │   ├── popup.css        # Extension styling
│   │   └── popup.js         # Scan, map, and autofill communication
│   └── scripts/
│       ├── background.js    # Service worker
│       └── content.js       # Webpage DOM scanner & autofiller
└── README.md
```

---

## 🚀 Getting Started

### 1. Prerequisites
- **Java 21** or later (OpenJDK / Temurin).
- **Maven 3.9+** (or use the configured Maven path).
- **Google Chrome** browser.

### 2. Running the Spring Boot Backend

From the repository root:
```powershell
cd d:\FormPilot\backend
mvn spring-boot:run
```
*(If Maven is not on your global PATH, execute `& "$env:USERPROFILE\maven\apache-maven-3.9.9\bin\mvn.cmd" spring-boot:run`)*

The server will start on port `8080`.
- Health check: `http://localhost:8080/api/health`
- Web application: `http://localhost:8080/index.html`
- Swagger UI API documentation: `http://localhost:8080/swagger-ui.html`
- H2 Database Console: `http://localhost:8080/h2-console` (JDBC URL: `jdbc:h2:file:./data/formpilot_dev`, User: `sa`, Password: *empty*)

---

## 🧩 Installing the Chrome Extension

1. Open **Google Chrome** and navigate to `chrome://extensions`.
2. Toggle on **Developer mode** in the top-right corner.
3. Click the **Load unpacked** button.
4. Select the folder `d:\FormPilot\extension`.
5. The **FormPilot** extension icon will now appear in your Chrome toolbar.

---

## 🧪 Testing the End-to-End Workflow

1. **Register an Account**:
   - Go to `http://localhost:8080/login.html` and click **Register**.
   - Fill in your name, email, and password, or click **Quick Demo Credentials** to register instantly.
2. **Populate Your Vault**:
   - Go to the **Information Vault** (`profile.html`).
   - Add your Education, Experience, Skills, and Social Links.
3. **Upload & Test OCR**:
   - Go to **Documents** (`documents.html`).
   - Upload a sample PDF or resume image, click **Run OCR Extraction**, review the extracted values side-by-side, and confirm merging them into your vault.
4. **Test the Chrome Extension on the Testbed**:
   - Open `http://localhost:8080/sample-form.html` in Chrome.
   - Click the **FormPilot extension icon** in your toolbar.
   - Log in with your FormPilot account credentials.
   - Click **Analyze Form** — observe the detected fields and confidence-mapped values.
   - Click **Autofill Form** — watch every field automatically populate and trigger standard browser change events!
5. **Track Your Application**:
   - Go to **Application Tracker** (`applications.html`) to log and track your progress through interviews and offers.

---

## 🔒 Security Best Practices
- Passwords hashed using **BCrypt** with high-entropy salt.
- JWT tokens signed with HMAC-SHA256 and configured with 24-hour expiration.
- Document storage isolates uploaded binary payloads outside the web root.
- Strict authorization checks on all ID lookups prevent cross-tenant data access.
