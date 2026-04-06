const fs = require("fs");
const path = require("path");
const { chromium } = require("playwright");

async function run() {
  const artifactDir = path.join(__dirname, "..", "output", "playwright");
  fs.mkdirSync(artifactDir, { recursive: true });

  const browser = await chromium.launch({ headless: true });
  const page = await browser.newPage({
    viewport: { width: 1440, height: 960 }
  });

  try {
    await page.goto("https://www.saucedemo.com/", {
      waitUntil: "domcontentloaded",
      timeout: 60000
    });

    await page.fill('[data-test="username"]', "standard_user");
    await page.fill('[data-test="password"]', "secret_sauce");
    await page.click('[data-test="login-button"]');

    await page.waitForURL("**/inventory.html", { timeout: 30000 });
    await page.click('[data-test="add-to-cart-sauce-labs-backpack"]');
    await page.click('[data-test="shopping-cart-link"]');

    await page.waitForURL("**/cart.html", { timeout: 30000 });

    const screenshotPath = path.join(artifactDir, "cart-page.png");
    await page.screenshot({ path: screenshotPath, fullPage: true });

    console.log("Automation completed successfully.");
    console.log(`Screenshot saved to: ${screenshotPath}`);
  } finally {
    await browser.close();
  }
}

run().catch((error) => {
  console.error("Automation failed.");
  console.error(error);
  process.exit(1);
});
