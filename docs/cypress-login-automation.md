# Cypress Login Automation

## Test objective

Validate both successful and unsuccessful login behavior for the Lumbini Province Data Management System.

## Framework design

This Cypress implementation uses the Page Object Model (POM):

- `cypress/pages/LoginPage.js`: page object for login actions
- `cypress/pages/DashboardPage.js`: page object for dashboard assertions
- `cypress/e2e/login.cy.js`: test spec that uses the page objects
- `cypress.config.js`: Cypress and HTML report configuration
- `cypress.env.json`: local credentials for execution

## Run commands

Open interactive Cypress:

```bash
npm run cy:open
```

Run headless and generate report:

```bash
npm run cy:report
```

## Covered scenarios

- Positive: valid admin username and password logs in successfully
- Negative: invalid username shows an authentication error
- Negative: valid username with wrong password shows an authentication error
- Negative: empty username and password show required field validations
- Negative: empty password shows the password required validation
- Negative: empty username shows the username required validation

## Report location

After execution, open:

`cypress/reports/html/index.html`
