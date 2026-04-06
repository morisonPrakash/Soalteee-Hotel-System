# Playwright Automation Demo

This project uses Playwright with Node.js to automate a simple e-commerce flow on Sauce Demo.

## What it does

The script:

1. Opens the Sauce Demo website
2. Logs in with the demo account
3. Adds one product to the cart
4. Opens the cart page
5. Saves a screenshot in `output/playwright/`

## Setup

Install dependencies:

```bash
npm install
```

Install the Chromium browser used by Playwright:

```bash
npx playwright install chromium
```

## Run

```bash
npm start
```

## Output

After running, the screenshot will be created here:

`output/playwright/cart-page.png`

## Project structure

- `src/run-saucedemo.js`: main automation script
- `README.md`: setup and usage instructions
- `package.json`: project metadata and scripts
