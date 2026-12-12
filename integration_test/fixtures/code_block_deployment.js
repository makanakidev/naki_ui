// Verifies the real package assets in the regression-test document.
(() => {
  const errors = [];
  window.addEventListener("error", (event) => errors.push(event.message));
  window.addEventListener("unhandledrejection", (event) => {
    errors.push(String(event.reason));
  });

  function finish(result) {
    const report = document.createElement("script");
    report.id = "codeblock-deployment-result";
    report.type = "application/json";
    report.textContent = JSON.stringify(result);
    document.body.appendChild(report);
  }

  function inspect(attempt = 0) {
    const links = ["light", "dark"].map((mode) => {
      const selector = `link[rel="stylesheet"][href$="github-${mode}.min.css"]`;
      const matches = [...document.querySelectorAll(selector)];
      return { mode, matches, link: matches[0] };
    });
    const blocks = ["light", "dark"].map((mode) => {
      return document.querySelector(
        `naki-codeblock[data-code-theme="${mode}"]`,
      );
    });

    const styleRegions = document.querySelectorAll('#naki-styles');
    const componentStyles = styleRegions[0]?.textContent ?? '';

    const ready =
      styleRegions.length === 1 && componentStyles.length > 0 &&
      links.every(({ link }) => link?.sheet?.cssRules.length > 0) &&
      blocks.every((block) =>
        block?.querySelector("code[data-highlighted] .hljs-keyword"),
      );

    if (!ready) {
      if (attempt < 200) {
        setTimeout(() => inspect(attempt + 1), 50);
      } else {
        finish({
          passed: false,
          reason: "Stylesheets or hydrated blocks were not ready",
          errors,
        });
      }
      return;
    }

    const colors = blocks.map((block) => ({
      source: getComputedStyle(block.querySelector("code")).color,
      keyword: getComputedStyle(block.querySelector(".hljs-keyword")).color,
    }));

    const expected = [
      { source: "rgb(36, 41, 46)", keyword: "rgb(215, 58, 73)" },
      { source: "rgb(201, 209, 217)", keyword: "rgb(255, 123, 114)" },
    ];

    const paletteLinks = links.map(({ mode, matches, link }) => ({
      mode,
      count: matches.length,
      href: link.href,
    }));

    const highlighterScripts = [
      ...document.querySelectorAll(`script[src$="hljs.min.js"]`),
    ].map((script) => script.src);

    const passed =
      JSON.stringify(colors) === JSON.stringify(expected) &&
      paletteLinks.every(({ count }) => count === 1) &&
      highlighterScripts.length === 1 &&
      errors.length === 0;

    finish({
      passed,
      base: document.baseURI,
      paletteLinks,
      highlighterScripts,
      styleRegionCount: styleRegions.length,
      colors,
      errors,
    });
  }

  window.addEventListener("DOMContentLoaded", () => inspect());
})();
