const loginPage = require("../pages/LoginPage");
const dashboardPage = require("../pages/DashboardPage");

describe("Lumbini Province Data Management System login", () => {
  const username = Cypress.env("username");
  const password = Cypress.env("password");
  const allowExpectedAuthError = () => {
    cy.on("uncaught:exception", (error) => {
      const message = error && error.message ? error.message : "";
      return message.includes("status code 404") || message.includes("status code 401") ? false : undefined;
    });
  };

  before(() => {
    expect(username, "username must be provided in cypress.env.json").to.be.a("string").and.not.be.empty;
    expect(password, "password must be provided in cypress.env.json").to.be.a("string").and.not.be.empty;
  });

  beforeEach(() => {
    loginPage.visit();
  });

  it("logs in successfully with valid admin credentials", () => {
    loginPage.login(username, password);

    dashboardPage.waitForDashboard();
    dashboardPage.verifyDashboardWidgets();

    cy.screenshot("dashboard-after-login");
  });

  it("shows an authentication error for an invalid username", () => {
    allowExpectedAuthError();
    loginPage.login("wrong@example.com", "wrongpass");

    loginPage.verifyStayedOnLoginPage();
    loginPage.verifyTextVisible("Invalid username.");
  });

  it("shows an authentication error for a valid username and invalid password", () => {
    allowExpectedAuthError();
    loginPage.login(username, "wrongpass");

    loginPage.verifyStayedOnLoginPage();
    loginPage.verifyTextVisible("Bad credentials");
  });

  it("shows required field validations when both username and password are empty", () => {
    loginPage.login("", "");

    loginPage.verifyStayedOnLoginPage();
    loginPage.verifyTextVisible("प्रयोगकर्तानाम आवश्यक छ।");
    loginPage.verifyTextVisible("पासवर्ड अनिवार्य छ।");
  });

  it("shows password required validation when password is empty", () => {
    loginPage.login(username, "");

    loginPage.verifyStayedOnLoginPage();
    loginPage.verifyTextVisible("पासवर्ड अनिवार्य छ।");
  });

  it("shows username required validation when username is empty", () => {
    loginPage.login("", password);

    loginPage.verifyStayedOnLoginPage();
    loginPage.verifyTextVisible("प्रयोगकर्तानाम आवश्यक छ।");
  });
});
