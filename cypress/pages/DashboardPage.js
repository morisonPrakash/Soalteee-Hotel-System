class DashboardPage {
  waitForDashboard() {
    cy.url().should("eq", `${Cypress.config("baseUrl")}/`);
    cy.contains("Monitoring Dashboard", { timeout: 30000 }).should("be.visible");
  }

  verifyDashboardWidgets() {
    cy.contains("Key Metrics").should("be.visible");
    cy.contains("Total Indicators").should("be.visible");
    cy.contains("Total Sector").should("be.visible");
  }
}

module.exports = new DashboardPage();
