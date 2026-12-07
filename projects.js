// =============================================================
//  YOUR PORTFOLIO DATA: the only file you need to edit.
//  To add a project:
//    1. Put its folder in /projects  (e.g. projects/06-my-new-project/)
//    2. Copy one { ... } block below, paste it at the TOP of PROJECTS, fill it in
//    3. Add a row to the table in README.md
//    4. Commit + push
// =============================================================

const REPO = "https://github.com/ss865/ss865.github.io/tree/main/projects/";

window.PROFILE = {
  name: "Sidharth Sreedhar",
  tagline: "Data analyst who turns messy business data into decisions.",
  about: [
    "Senior at Saint Joseph's University: B.S. Computer Science + B.S.BA Business Intelligence & Analytics (May 2027).",
    "Data Analyst Intern, Sales @ Acutec Precision Aerospace: demand-plan reviews, SQL reporting, Python automation.",
    "Data Apprenticeship @ U2X AI."
  ],
  github: "https://github.com/ss865/ss865.github.io",
  tableau: "https://public.tableau.com/app/profile/sidharth.sreedhar/vizzes",
  linkedin: "https://www.linkedin.com/in/sidharth-sreedhar865",
  email: "",             // paste your email here
  resume: ""             // e.g. "assets/Sidharth_Sreedhar_Resume.pdf"
};

window.PROJECTS = [
  {
    id: "wine-sales-forecasting",
    title: "Forecasting Monthly Wine Sales: ARIMA vs. ETS",
    board: "Wine Sales Forecast",            // short name for the departures board (optional)
    featured: true,
    date: "Fall 2026",
    course: "R Programming (DSS 445)",
    tags: ["R", "Forecasting", "Time Series"],
    question: "How much wine will sell over the next 12 months, and which model should a planner trust?",
    summary: "Compared ARIMA, ETS and a seasonal-naive baseline on a 12-month holdout the models never saw, then used the winner to forecast the next year with prediction ranges.",
    metrics: [
      { label: "Holdout MAPE", value: "9.4%" },
      { label: "RMSE vs. baseline", value: "−11%" },
      { label: "12-mo forecast", value: "314.8K L" }
    ],
    takeaways: [
      "Build inventory before Q4: December demand is over 2× January.",
      "Plan with the ranges: use the upper 95% bound for safety stock.",
      "ARIMA beats the baseline modestly, typical for a strongly seasonal series."
    ],
    images: [
      { src: "projects/01-wine-sales-forecasting/images/05_final_forecast.png", caption: "12-month ARIMA forecast with 80/95% ranges" },
      { src: "projects/01-wine-sales-forecasting/images/03_holdout_test.png", caption: "Holdout test: forecasts vs. actual" },
      { src: "projects/01-wine-sales-forecasting/images/02_seasonality.png", caption: "Seasonality: December peak every year" },
      { src: "projects/01-wine-sales-forecasting/images/04_residuals.png", caption: "Residual diagnostics" }
    ],
    links: [ { label: "Code & README", url: REPO + "01-wine-sales-forecasting" } ]
  },
  {
    id: "ecommerce-sql",
    title: "E-Commerce Sales Analysis",
    board: "E-Commerce Sales SQL",
    date: "",
    course: "Database Management Systems",
    tags: ["SQL", "Databases", "Window Functions"],
    question: "Which products, companies and customers drive revenue in an online electronics marketplace, and where is inventory missing?",
    summary: "Enforced data integrity with primary and foreign keys and deliberate CASCADE and RESTRICT rules, then answered 10 business questions using joins, anti-joins, CTEs and window functions.",
    metrics: [
      { label: "Business queries", value: "10" },
      { label: "Tables", value: "6" }
    ],
    takeaways: [
      "Ranked each company's annual revenue with RANK() OVER.",
      "Found each company's best-selling category with ROW_NUMBER() PARTITION BY.",
      "Used an anti-join to find products no seller lists."
    ],
    images: [],
    links: [ { label: "Code & README", url: REPO + "02-ecommerce-sql-analysis" } ]
  },
  {
    id: "tableau",
    title: "Tableau Public Dashboards",
    board: "Tableau Dashboards",
    date: "Ongoing",
    course: "DSS 416",
    tags: ["Tableau", "Dashboards"],
    question: "",
    summary: "My published Tableau Public workbooks. Open the gallery to explore them live.",
    metrics: [],
    takeaways: [],
    images: [],
    links: [ { label: "View on Tableau Public", url: "https://public.tableau.com/app/profile/sidharth.sreedhar/vizzes" } ]
  },
  {
    id: "restaurant-database",
    title: "Restaurant Database Design & Analysis",
    board: "Restaurant Database",
    date: "",
    course: "Database Management Systems",
    tags: ["SQL", "Databases"],
    question: "How do pricing and menu variety compare across restaurants and the chefs who work there?",
    summary: "Designed a schema with two many-to-many bridge tables and wrote 5 analysis queries. I also fixed a 'top restaurant' query that silently dropped ties.",
    metrics: [
      { label: "Top avg. price", value: "$13.50" },
      { label: "Restaurants tied", value: "3" }
    ],
    takeaways: [
      "La Trattoria, Bistro Paris and Indian Spice tie for the highest average menu price.",
      "Ties are now handled by a subquery instead of ORDER BY + top row."
    ],
    images: [],
    links: [ { label: "Code & README", url: REPO + "03-restaurant-database" } ]
  },
  {
    id: "library-catalog",
    title: "Library Catalog System",
    board: "Library Catalog",
    date: "",
    course: "",
    tags: ["Java", "OOP"],
    question: "",
    summary: "A menu-driven catalog for books, CDs and DVDs built on an inheritance hierarchy, with search, add and remove operations and CSV import and export.",
    metrics: [ { label: "Item types", value: "3" }, { label: "Menu features", value: "9" } ],
    takeaways: [],
    images: [],
    links: [ { label: "Code & README", url: REPO + "04-library-catalog-java" } ]
  },
  {
    id: "substitution-cipher",
    title: "Substitution Cipher: Encoder / Decoder",
    board: "Substitution Cipher",
    date: "",
    course: "",
    tags: ["Java"],
    question: "",
    summary: "A command-line tool that encrypts and decrypts messages with a 52-character key loaded from a file. It validates input and handles errors without crashing.",
    metrics: [],
    takeaways: [],
    images: [],
    links: [ { label: "Code & README", url: REPO + "05-substitution-cipher-java" } ]
  }
];
