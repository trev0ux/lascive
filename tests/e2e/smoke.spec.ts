import {test,expect} from '@playwright/test'
test('public journey opens fragrance details',async({page})=>{
 await page.goto('/')
 await expect(page.getByRole('heading',{name:'Sua audiência tem um perfume ideal.'})).toBeVisible()
 await page.getByRole('link',{name:'Ver demonstração'}).click()
 await page.getByRole('article').filter({hasText:'Khamrah'}).getByRole('link',{name:'Ver detalhes'}).click()
 await expect(page.getByRole('heading',{name:'Khamrah',exact:true})).toBeVisible()
 await expect(page.getByRole('heading',{name:'Reviews de creators'})).toBeVisible()
 await expect(page.getByText('Compra indisponível até confirmação de estoque e procedência.')).toBeVisible()
})
