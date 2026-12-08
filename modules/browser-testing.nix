# Browsers and end-to-end testing tooling (Chrome, Chromium, Playwright).
#
# On NixOS the browsers that `npx playwright install` downloads cannot run
# (they expect a standard Linux filesystem layout). Instead, Playwright is
# pointed at browsers built by Nix. Keep the npm `@playwright/test` version
# in your projects equal to `pkgs.playwright-driver.version`.
{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    google-chrome # `google-chrome-stable`, also usable with --headless
    chromium
    chromedriver # Selenium / WebDriver
    playwright-test # `playwright` CLI: test, codegen, show-trace…
  ];

  environment.sessionVariables = {
    PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
    PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
    # Puppeteer: use the system Chrome instead of downloading one.
    PUPPETEER_SKIP_DOWNLOAD = "1";
    PUPPETEER_EXECUTABLE_PATH = "${pkgs.google-chrome}/bin/google-chrome-stable";
    CHROME_BIN = "${pkgs.google-chrome}/bin/google-chrome-stable";
  };
}
