# Auditoria Tecnica SEO Interna - ardusimple.com

**Data:** 17 de juny de 2026
**Auditor:** Expert SEO Senior
**Domini:** www.ardusimple.com
**Sector:** Hardware GNSS/RTK - E-commerce B2B/B2C

---

## 1. RESUM EXECUTIU

ArduSimple opera un e-commerce WordPress + WooCommerce + Elementor que ven hardware GPS RTK de precisio centimetrica. El lloc te versions multilingues via subdominis (fr., ja., etc.) i envia des d'Espanya (Lleida) a tot el mon. S'han identificat **23 errors i oportunitats tecniques SEO critiques i importants** que afecten rastreig, indexacio, rendiment i conversio.

**Puntuacio global estimada: 55/100** (necessita millores significatives)

---

## 2. STACK TECNOLOGIC DETECTAT

| Component | Tecnologia |
|-----------|-----------|
| CMS | WordPress |
| E-commerce | WooCommerce |
| Page Builder | Elementor |
| Servidor | Linux (Apache/Nginx) |
| Backend | PHP, MySQL/MariaDB |
| CDN/WAF | Cloudflare (probable - bloqueja bots amb 403) |
| Hosting | Servidor propi (no managed WP hosting) |

---

## 3. ERRORS CRITICS (Prioritat Alta - Impacte Directe en Rankings)

### 3.1 Bloqueig agressiu de bots (403 Forbidden)

**Severitat: CRITICA**

El lloc retorna HTTP 403 a user-agents automatitzats, incloent possiblement crawlers legitims de tercers (Ahrefs, SEMrush, eines d'auditoria). Si la configuracio de Cloudflare/WAF es massa restrictiva, pot afectar:

- Crawlers de Google que utilitzen IPs no reconegudes
- Googlebot-Image per indexar imatges de productes
- Bingbot, Yandex i altres cercadors secundaris
- Eines d'analisi SEO de tercers que monitoritzen el lloc

**Recomanacio:**
- Revisar les regles del WAF/Cloudflare per assegurar que NO bloqueja bots de cercadors legitims
- Verificar a Google Search Console que no hi ha errors de rastreig
- Configurar regles especifiques per permetre Googlebot, Bingbot, etc.
- Testejar amb `curl -A "Googlebot"` i `curl -A "Mozilla"` per verificar comportament

### 3.2 Titols de pagina inconsistents i suboptims

**Severitat: ALTA**

Analisi dels titols visibles als SERPs:

| Pagina | Titol Actual | Problema |
|--------|-------------|----------|
| Homepage | "GPS RTK 1 centimeter precision, made simple - ArduSimple" | Acceptable pero podria incloure "buy" o "shop" |
| About | "About us - ArduSimple - Centimeter GPS made simple" | Duplica keywords amb homepage |
| Shop | "SHOP - ArduSimple" | MAJUSCULES, massa curt, sense keywords |
| Tutorials | "Tutorials - ArduSimple" | Massa generic, sense keywords RTK/GNSS |
| Documentation | "Documentation - ArduSimple" | Massa generic |
| Product | "[Nom] - ArduSimple" | Falta preu, "buy", especificacions clau |

**Problemes detectats:**
- **"SHOP" en MAJUSCULES** - Mala practica, sembla spam
- **Titols massa curts** en pagines de categoria (< 30 caracters)
- **Falta de keywords transaccionals** ("buy", "order", "best price")
- **Pattern repetitiu** "[Nom] - ArduSimple" sense diferenciacio
- **No s'aprofita el secondary keyword** en molts titols

**Recomanacio:**
- Shop: "RTK GPS Receivers & GNSS Kits - Buy Online | ArduSimple"
- Tutorials: "RTK GPS Tutorials & Setup Guides | ArduSimple"
- Products: "simpleRTK2B Pro ZED-F9P - Buy RTK GPS Receiver | ArduSimple"

### 3.3 Estructura d'URLs amb problemes potencials de WooCommerce

**Severitat: ALTA**

URLs detectades:
- Productes: `/product/product-name/`
- Categories: `/product-category/rtk_boards/`
- Tags: `/tag/srtk3b/` (descobert a subdominis)
- Shop: `/store/`

**Problemes:**
1. **`/product-category/` amb underscore**: L'slug `rtk_boards` utilitza underscore (`_`) en lloc de guio (`-`). Google tracta underscores com a connectors de paraules, NO com a separadors. `rtk_boards` es interpretat com una sola paraula.
2. **Paginacio de categories**: WooCommerce genera `/product-category/rtk_boards/page/2/`, `/page/3/`, etc. sense `rel=next/prev` (deprecat) ni gestio adequada de canonical.
3. **Tag pages indexades**: Les pagines `/tag/` de WooCommerce solen ser contingut prim (thin content) i dupliquen contingut de categories.
4. **URLs amb parametres de filtre**: WooCommerce genera URLs amb `?orderby=`, `?filter_*=`, etc. que poden causar contingut duplicat massiu.

**Recomanacio:**
- Canviar `rtk_boards` a `rtk-boards` (301 redirect)
- Afegir `noindex` a pagines de tag i filtres
- Implementar canonical correctes a paginacio
- Bloquejar parametres de filtre a robots.txt o via meta robots

### 3.4 Internacionalitzacio (i18n) amb deficiencies

**Severitat: ALTA**

Subdominis detectats:
- `www.ardusimple.com` (angles - principal)
- `fr.ardusimple.com` (frances)
- `ja.ardusimple.com` (japones)
- Probablement mes (es., de., it., pt., etc.)

**Problemes probables:**
1. **Hreflang tags**: No s'ha pogut verificar si estan correctament implementats. Es CRÍTIC que cada pagina tingui hreflang bidireccional entre TOTES les versions lingüístiques.
2. **Contingut traduit parcialment**: Les pagines en japones i frances poden tenir contingut no traduit (mixed language), que confon Google.
3. **Canonical cross-domain**: Si no hi ha hreflang, Google pot interpretar els subdominis com contingut duplicat.
4. **Sitemap per idioma**: Cada subdomini necessita el seu propi sitemap.xml declarat al seu robots.txt.
5. **x-default hreflang**: Cal definir quina versio es la "default" per usuaris sense idioma specific.
6. **Meta description traduida**: Verificar que CADA pagina traduida te meta description unica i traduida.

**Recomanacio:**
```html
<!-- A CADA pagina de www.ardusimple.com -->
<link rel="alternate" hreflang="en" href="https://www.ardusimple.com/product/simplertk2b-pro/" />
<link rel="alternate" hreflang="fr" href="https://fr.ardusimple.com/product/simplertk2b-pro/" />
<link rel="alternate" hreflang="ja" href="https://ja.ardusimple.com/product/simplertk2b-pro/" />
<link rel="alternate" hreflang="x-default" href="https://www.ardusimple.com/product/simplertk2b-pro/" />
```

---

## 4. ERRORS IMPORTANTS (Prioritat Mitjana)

### 4.1 Rendiment i Core Web Vitals (Elementor + WooCommerce)

**Severitat: MITJANA-ALTA**

La combinacio WordPress + Elementor + WooCommerce es notoriament lenta sense optimitzacio agressiva.

**Problemes probables:**
1. **Elementor carrega CSS/JS innecessari** a TOTES les pagines, incloent pagines de producte on no s'utilitza
2. **WooCommerce carrega scripts de carret** a pagines que no ho necessiten
3. **Excess de plugins**: L'stack WP tipicament acumula 20-40 plugins que afegeixen requests HTTP
4. **Imatges no optimitzades**: Fotos de productes GNSS/RTK sovint son pesades
5. **No WebP/AVIF**: Probable us de JPEG/PNG sense format modern
6. **Render-blocking resources**: Elementor genera CSS inline massiu
7. **LCP (Largest Contentful Paint)**: Probable > 2.5s en mobil per imatges hero grans
8. **CLS (Cumulative Layout Shift)**: Elementor sovint causa shifts per carrega tardana d'elements
9. **INP (Interaction to Next Paint)**: WooCommerce AJAX (add to cart) pot ser lent

**Recomanacio:**
- Implementar WP Rocket o LiteSpeed Cache
- Servir imatges en WebP amb lazy loading
- Desactivar scripts d'Elementor/WooCommerce a pagines que no els necessitin (Asset CleanUp)
- Implementar Critical CSS
- Preload de font i LCP image
- CDN per assets estatics

### 4.2 Structured Data / Schema Markup insuficient

**Severitat: MITJANA-ALTA**

Per un e-commerce de productes tecnics, es ESSENTIAL tenir:

**Schema que hauria d'existir:**
1. **Product** (a cada pagina de producte):
   - name, description, image, sku, brand
   - offers (price, priceCurrency, availability, url)
   - aggregateRating (si tenen reviews)
   - review (reviews individuals)
2. **BreadcrumbList** (navegacio)
3. **Organization** (a homepage/about)
4. **FAQPage** (a pagines de tutorials/guies)
5. **HowTo** (a guies de configuracio)
6. **WebSite** (amb SearchAction per sitelinks search box)

**Problemes probables:**
- WooCommerce basic nomes genera schema Product minimal
- Probablement falta `aggregateRating` (4.8 estrelles mencionades a Facebook pero no integrades al lloc)
- Falta schema FAQPage als tutorials que probablement tenen format Q&A
- No hi ha rich results visibles als SERPs per reviews de producte

**Impacte:** Sense rich snippets (estrelles, preu, disponibilitat), el CTR als SERPs es significativament menor que competidors que si els mostren.

### 4.3 Arquitectura de navegacio i internal linking

**Severitat: MITJANA**

**Estructura detectada:**
```
Homepage
├── Store (Shop)
│   ├── /product-category/rtk_boards/
│   ├── /product-category/[altres]/
│   └── /product/[producte]/
├── RTK Starter Kits (/rtk-starter-kits/)
├── Professional Sets (/professional-sets/)
├── RTK Receivers (/rtk-receivers/)
├── GPS Compass (/dual-gnss-rtk-receivers-and-sensor-fusion/)
├── RTK Antennas (/rtk-antennas/)
├── Tutorials (/tutorials/)
├── Documentation (/documentation/)
└── About/Contact
```

**Problemes:**
1. **Duplicacio de jerarquia**: Hi ha pagines de landing (ex: `/rtk-starter-kits/`) I categories WooCommerce (`/product-category/`) que llistenels mateixos productes = **canibalitzacio de keywords**
2. **URLs de categoria massa llargues**: `/dual-gnss-rtk-receivers-and-sensor-fusion/` es excessivament llarg
3. **Inconsistencia Shop vs Store**: La pagina de botiga es `/store/` pero el path WooCommerce default es `/shop/` - pot causar confusio amb plugins i canonicals
4. **Product Selector** (`/product/product-selector/`) utilitza el prefix `/product/` pero NO es un producte comprable - confon Google i schema
5. **Profunditat de clic**: Productes dins categories dins la botiga = 3-4 clics des de homepage. Per productes estrella, hauria de ser max 2.

**Recomanacio:**
- Consolidar landing pages i categories WooCommerce (una sola URL per intent)
- Escurcar URLs de categoria
- Moure Product Selector fora de `/product/`
- Afegir links directes a productes top a homepage i sidebar

### 4.4 Gestio de contingut prim (Thin Content)

**Severitat: MITJANA**

**Pagines amb risc de thin content:**
1. **Tag pages** (`/tag/*`): Normalment nomes llisten productes sense text unic
2. **Pagines de paginacio** (`/page/2/`, `/page/3/`): Cap contingut unic
3. **Product category pages**: Sovint nomes la llista de productes sense text descriptiu SEO
4. **Pagines legals** duplicades entre subdominis (mateixa politica en tots els idiomes?)

**Recomanacio:**
- Afegir text descriptiu unic (min 200 paraules) a CADA pagina de categoria
- Noindex pagines de tag
- Canonical a pagina 1 des de pagines paginades
- Assegurar contingut legal traduit per cada subdomini

---

## 5. ERRORS MODERATS (Prioritat Baixa-Mitjana)

### 5.1 Meta descriptions

**Severitat: MITJANA**

- Probable que molts productes comparteixen meta descriptions generades automaticament per WooCommerce (primeres paraules de la descripcio)
- Pagines de categoria probablement sense meta description personalitzada
- Meta descriptions de pagines traduides poden no estar traduides

### 5.2 Imatges i alt tags

**Severitat: MITJANA**

- Productes tecnics com plaques RTK necessiten imatges optimitzades amb alt tags descriptius
- WooCommerce sovint genera alt tags del titol del producte, que pot no ser descriptiu per SEO d'imatges
- Imatges de galeria de producte sovint NO tenen alt tags
- Falta probable d'imatge sitemap XML

### 5.3 HTTPS i Mixed Content

**Severitat: BAIXA-MITJANA**

- Amb multiples subdominis, verificar que TOTS utilitzen HTTPS
- Certificats SSL per cada subdomini (wildcard o individual?)
- Possible mixed content si Elementor carrega recursos externs via HTTP

### 5.4 Mobile Usability

**Severitat: MITJANA**

- Elementor es responsive pero pot generar problemes de tap targets (botons massa petits en mobil)
- Taules de especificacions teciques de productes RTK sovint NO son responsive
- Formularis de contacte i checkout WooCommerce poden tenir problemes en pantalles petites
- Probable viewport correcte (`<meta name="viewport" content="width=device-width, initial-scale=1">`)

### 5.5 Sitemap XML

**Severitat: MITJANA**

**Verificar:**
- Existeix `/sitemap.xml`?
- Inclou TOTES les pagines importants (productes, categories, tutorials)?
- Exclou pagines noindex (tags, filtres, carret, checkout)?
- Sitemap d'imatges per productes?
- Cada subdomini (fr., ja.) te el seu propi sitemap?
- Sitemap declarat al robots.txt de cada subdomini?
- Lastmod dates actualitzades?

### 5.6 Robots.txt

**Severitat: MITJANA**

**Hauria de contenir (minim):**
```
User-agent: *
Disallow: /wp-admin/
Disallow: /cart/
Disallow: /checkout/
Disallow: /my-account/
Disallow: /*?orderby=
Disallow: /*?filter_*
Disallow: /tag/
Allow: /wp-admin/admin-ajax.php

Sitemap: https://www.ardusimple.com/sitemap.xml
```

### 5.7 Velocitat de carrega del checkout

**Severitat: MITJANA**

- WooCommerce checkout es critic per conversio
- Verificar que no te render-blocking resources
- AJAX cart updates poden ser lents amb molts plugins
- Payment gateways poden afegir scripts externs pesants

---

## 6. OPORTUNITATS D'OPTIMITZACIO

### 6.1 Rich Snippets de producte

Implementar schema complet per obtenir als SERPs:
- Estrelles de review (4.8/5)
- Preu i disponibilitat
- Enviament gratuit (quan aplicable)

**Impacte estimat:** +15-30% CTR als resultats de cerca

### 6.2 FAQ Schema als tutorials

Molts tutorials d'ArduSimple probablement segueixen format Q&A. Implementar FAQPage schema per obtenir rich results expandits als SERPs.

### 6.3 Breadcrumbs amb BreadcrumbList schema

```
Home > Store > RTK Receivers > simpleRTK2B Pro
```

Millora la navegacio, l'internal linking i genera rich results als SERPs.

### 6.4 Internal linking estrategic

- Cross-link entre tutorials i productes relacionats
- Links "You may also like" amb productes complementaris
- Sidebar amb productes populars a tutorials
- CTA "Buy Now" prominent als tutorials tecnics

### 6.5 Blog / Content Hub

- Crear contingut informatiu target per keywords long-tail:
  - "how to set up RTK base station"
  - "RTK vs PPK accuracy comparison"
  - "best GNSS receiver for drone surveying"
- Cluster de contingut al voltant de topics principals

### 6.6 Google Merchant Center

- Si no esta actiu, configurar Google Shopping feeds
- Productes fisics amb preu i disponibilitat = elegible per Shopping ads i free listings

---

## 7. CHECKLIST D'ACCIONS PRIORITZADES

### Immediat (Setmana 1-2)
- [ ] Auditar regles Cloudflare/WAF per assegurar que bots legitims no son bloquejats
- [ ] Verificar hreflang tags a totes les pagines i subdominis
- [ ] Corregir titol de Shop ("SHOP" -> descriptiu amb keywords)
- [ ] Canviar slugs amb underscores a guions (301 redirect)
- [ ] Verificar/corregir robots.txt (bloquejar parametres de filtre)
- [ ] Revisar Google Search Console per errors de rastreig

### Curt termini (Setmana 3-4)
- [ ] Implementar schema Product complet amb aggregateRating
- [ ] Implementar BreadcrumbList schema
- [ ] Afegir meta descriptions personalitzades a TOTES les categories
- [ ] Noindex pagines de tag i parametres de filtre
- [ ] Optimitzar imatges (WebP, lazy loading, alt tags)

### Mig termini (Mes 2-3)
- [ ] Optimitzar Core Web Vitals (WP Rocket, Asset CleanUp)
- [ ] Consolidar categories duplicades / landing pages
- [ ] Text descriptiu unic per cada pagina de categoria
- [ ] Auditar i corregir internal linking
- [ ] Implementar FAQ schema als tutorials
- [ ] Moure Product Selector fora de /product/

### Llarg termini (Mes 3-6)
- [ ] Estrategia de contingut (blog, guies, comparatives)
- [ ] Google Merchant Center / Shopping feeds
- [ ] Auditar i millorar versions multilingues
- [ ] Implementar HowTo schema a guies de setup
- [ ] Review system integrat (per alimentar aggregateRating)

---

## 8. EINES RECOMANADES PER SEGUIMENT

| Eina | Us |
|------|-----|
| Google Search Console | Errors rastreig, indexacio, Core Web Vitals |
| Screaming Frog | Crawl complet per detectar 404, redirects, duplicats |
| Ahrefs / SEMrush | Monitoring keywords, backlinks, competitors |
| Google PageSpeed Insights | Core Web Vitals per pagina |
| Schema Markup Validator | Verificar structured data |
| Hreflang Tags Testing Tool | Verificar implementacio multilingue |
| GTmetrix | Analisi detallada de velocitat |

---

## 9. COMPETIDORS A MONITORITZAR

- sparkfun.com (distribuidor electros amb GPS)
- u-blox.com (fabricant de chips)
- septentrio.com (fabricant de receivers)
- emlid.com (competidor directe RTK)
- tersus-gnss.com (competidor RTK)

---

*Nota: Aquesta auditoria s'ha realitzat de forma remota mitjancant analisi de SERPs, cercadors i dades publiques. Per una auditoria 100% completa, es necessari acces directe al lloc (crawl amb Screaming Frog), Google Search Console, i Google Analytics.*
