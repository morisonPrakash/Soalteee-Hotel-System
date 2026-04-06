class LoginPage {
  visit() {
    cy.visit("/login");
  }

  getEmailInput() {
    return cy.get("input").eq(0);
  }

  getPasswordInput() {
    return cy.get('input[type="password"]');
  }

  getLoginButton() {
    return cy.get('button[type="submit"]');
  }

  getPageBody() {
    return cy.get("body");
  }

  login(username, password) {
    this.getEmailInput().should("be.visible").clear();
    cy.wait(1000);
    if (username) {
      this.getEmailInput().type(username);
      cy.wait(1000);
    }

    this.getPasswordInput().should("be.visible").clear();
    cy.wait(1000);
    if (password) {
      this.getPasswordInput().type(password, { log: false });
      cy.wait(1000);
    }

    cy.wait(1000);
    this.getLoginButton().should("be.visible").click();
  }

  verifyStayedOnLoginPage() {
    cy.url().should("eq", `${Cypress.config("baseUrl")}/login`);
    this.getLoginButton().should("be.visible");
  }

  verifyTextVisible(text) {
    this.getPageBody().contains(text).should("be.visible");
  }
}

module.exports = new LoginPage();
