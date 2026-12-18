/**
 * Real UI flow for the asset-library blob fix: upload an image through the
 * asset library dialog, damage the stored blob on disk, reopen the dialog,
 * then upload the same file again and reopen once more.
 *
 * Env:
 *   PLAYWRIGHT_MODULE  path to playwright-core index.mjs
 *   CHROMIUM_PATH      browser executable
 *   CREATION_WEB_URL   vite dev server (default http://127.0.0.1:5179)
 *   OD_ROOT            creation_server --root directory (holds .opendirector)
 *   OD_OUT             output directory for screenshots and the log
 *   OD_LABEL           label used in the artifact names
 *   OD_PNG             image file to upload
 */
import { createHash } from "node:crypto";
import { mkdirSync, readFileSync, readdirSync, statSync, writeFileSync } from "node:fs";
import path from "node:path";

const { chromium } = await import(process.env.PLAYWRIGHT_MODULE ?? "playwright-core");
const base = process.env.CREATION_WEB_URL ?? "http://127.0.0.1:5179";
const root = process.env.OD_ROOT;
const outDir = process.env.OD_OUT;
const label = process.env.OD_LABEL ?? "tip";
const pngPath = process.env.OD_PNG;
const fileName = path.basename(pngPath);
const headers = { "X-OpenDirector-Request": "1" };
const log = [];
const say = (line) => {
  log.push(line);
  console.log(line);
};

mkdirSync(outDir, { recursive: true });
const blobsDir = path.join(root, ".opendirector", "library", "blobs");
const blobState = () =>
  readdirSync(blobsDir).map((name) => {
    const bytes = readFileSync(path.join(blobsDir, name));
    return {
      name,
      size: bytes.length,
      sha256: createHash("sha256").update(bytes).digest("hex"),
    };
  });

const browser = await chromium.launch({
  headless: true,
  ...(process.env.CHROMIUM_PATH ? { executablePath: process.env.CHROMIUM_PATH } : {}),
});

try {
  const page = await browser.newPage({
    locale: "zh-CN",
    viewport: { width: 1500, height: 1000 },
  });
  await page.addInitScript(() =>
    localStorage.setItem("opendirector.modelSetup.v1", "dismissed"),
  );
  page.setDefaultTimeout(30000);
  const cdp = await page.context().newCDPSession(page);
  await cdp.send("Network.setCacheDisabled", { cacheDisabled: true });

  const contentResponses = [];
  page.on("response", (response) => {
    const url = response.url();
    if (url.includes("/api/library/items/") && url.includes("/content")) {
      contentResponses.push(`${response.status()} ${url.split("/api/")[1]}`);
    }
  });

  const health = await (
    await page.request.get(`${base}/api/creation-test-health`, { headers })
  ).json();
  say(`health: isolated=${health.isolated} root=${health.root}`);

  const projectId = crypto.randomUUID();
  const created = await page.request.post(
    `${base}/api/creation/projects/${projectId}/commands`,
    {
      headers,
      data: {
        commandId: crypto.randomUUID(),
        projectId,
        type: "project.create",
        payload: { name: `Library blob flow ${projectId.slice(0, 8)}` },
      },
    },
  );
  say(`project.create: ${created.status()}`);

  await page.goto(`${base}/ai-tool/ai-canvas/${projectId}`);
  await page.getByText("已保存到本机", { exact: true }).waitFor();

  const openLibrary = async () => {
    await page.getByRole("button", { name: "资产库" }).first().click();
    await page.getByRole("button", { name: "上传素材" }).waitFor();
  };
  const closeLibrary = async () => {
    await page.getByRole("button", { name: "关闭资产库" }).click();
    await page.getByRole("button", { name: "上传素材" }).waitFor({ state: "detached" });
  };
  const upload = async () => {
    const [chooser] = await Promise.all([
      page.waitForEvent("filechooser"),
      page.getByRole("button", { name: "上传素材" }).click(),
    ]);
    await chooser.setFiles(pngPath);
    await page.locator(".cw-lib-card").first().waitFor();
    await page.waitForTimeout(500);
  };
  const cards = async () =>
    page.locator(".cw-lib-card").evaluateAll((nodes) =>
      nodes.map((node) => {
        const image = node.querySelector("img");
        const title = node.querySelector(".cw-lib-title")?.textContent ?? "";
        return {
          title,
          hasImg: Boolean(image),
          naturalWidth: image ? image.naturalWidth : null,
          placeholder: Boolean(node.querySelector(".cw-lib-placeholder")),
        };
      }),
    );
  const shot = async (name) => {
    const file = path.join(outDir, `${label}-${name}.png`);
    await page.screenshot({ path: file });
    say(`screenshot: ${file}`);
  };

  await openLibrary();
  await upload();
  say(`uploaded ${fileName}`);
  say(`blobs: ${JSON.stringify(blobState())}`);
  say(`cards (healthy): ${JSON.stringify(await cards())}`);
  await shot("1-healthy");

  const blob = path.join(blobsDir, readdirSync(blobsDir)[0]);
  const original = readFileSync(blob);
  writeFileSync(blob, original.subarray(0, Math.floor(original.length / 2)));
  say(
    `damaged ${path.basename(blob)}: ${original.length} -> ${statSync(blob).size} bytes`,
  );
  await closeLibrary();
  await openLibrary();
  await page.locator(".cw-lib-card").first().waitFor();
  await page.waitForTimeout(800);
  say(`cards (damaged): ${JSON.stringify(await cards())}`);
  await shot("2-damaged");

  await upload();
  say(`re-uploaded ${fileName}`);
  say(`blobs after the re-upload: ${JSON.stringify(blobState())}`);
  await closeLibrary();
  await openLibrary();
  await page.locator(".cw-lib-card").first().waitFor();
  await page.waitForTimeout(800);
  say(`cards (after the re-upload): ${JSON.stringify(await cards())}`);
  await shot("3-after-reupload");

  say(`content responses: ${JSON.stringify(contentResponses)}`);
  writeFileSync(path.join(outDir, `${label}-ui-flow.log`), log.join("\n") + "\n");
} finally {
  await browser.close();
}
