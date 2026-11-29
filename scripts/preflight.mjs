import { chromium } from '@playwright/test'
const browser = await chromium.launch({headless:true})
try {
 const page = await browser.newPage()
 await page.setContent('<h1>Playwright ready</h1>')
 if(await page.locator('h1').textContent() !== 'Playwright ready') throw new Error('Browser smoke failed')
 console.log('Chromium launch and DOM smoke passed')
} finally { await browser.close() }
