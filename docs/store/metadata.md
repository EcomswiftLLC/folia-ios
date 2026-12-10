# Folia: App Store listing (en-US)

Naming rule (owner, always): search keywords first, brand last, one colon.

| Field | Value | Limit |
|---|---|---|
| Name | PDF Scanner & Editor: Folia | 30 (is 27) |
| Subtitle | Scan, Sign, Merge, Compress | 30 (is 27) |
| Home screen name | Folia | |
| Keywords | document,ocr,text,split,password,lock,watermark,id card,jpg,converter,copier,receipt,paper | 100 |
| Category | Productivity (secondary: Business) | |
| Ads | AdMob banner ads only (below the Documents list) | |
| Bundle id | com.ecomswift.folia | |
| Fallback name if taken | Document Scanner & PDF: Folia (28) | |

Keyword rules: no word repeated from the name or subtitle, no spaces after commas, no other app brands.

Promotional text: Scan paper, sign, merge and compress PDFs. Private, on your device, made for iPhone and iPad.

## Description

Description (en-US), 2075 of 4000 characters. Honest wording: banner ads only, stated plainly; saving, sharing and exporting are never gated; every line matches a shipped feature. Paste into App Store Connect as is.

```
Scan paper into clean PDFs and work on the PDFs you already have, on your iPhone or iPad. Folia is a free document scanner and PDF toolkit. There is no account, and your documents stay on your device.

SCAN
- Scan with Apple's document camera, or add pages from Photos or Files
- Five looks for every page: Original, Auto, Magic colour, Grayscale and Black & white
- Crop by dragging the corners or with Find edges, rotate pages, and apply a look to all pages at once
- Reorder pages by dragging, and delete the ones you do not need

READ THE TEXT
- Text recognition runs on your device
- Export searchable PDFs, so you can search and copy the words inside them
- Copy the words from your scans with Extract text
- Search your documents by title and by the text on their pages

TWELVE TOOLS
- Scan pages and Photos to PDF
- ID card copy: front and back of a card on one A4 or US Letter sheet, at its real size
- Merge PDFs in any order, split a PDF, or compress one to send by email
- Sign and fill: draw your signature once, then add it, the date, text or a tick to any PDF
- Page numbers, and watermarks such as DRAFT or CONFIDENTIAL
- PDF to pictures: one JPG or PNG per page
- Extract text
- Protect a PDF with a password, or remove the password from one you have the password for

EXPORT YOUR WAY
- PDF or JPG pictures, with a page size (fit scan, A4 or US Letter) and a quality setting
- Share, save to Files, print, or save pictures to Photos

PRIVATE BY DESIGN
Scanning, text recognition, signing and every PDF tool run on your device. Folia never uploads your documents.

FREE, WITH ADS
Folia is free. One Google AdMob banner below the document list on the Documents screen pays for it, and it is the only ad in the app. Saving, sharing, printing, exporting and copying text never involve an ad. There are no in-app purchases and no subscription. If you allow tracking when iOS asks, the ads may use your advertising identifier. The app works the same either way. To report an ad, tap Report an ad in Settings.

Questions or ideas? Write to support@ecomswiftllc.com.
```

Facts behind the wording (keep them true when the app changes): looks = ScanFilter (5); twelve tools = ToolKind; page sizes = PageSizeOption (Fit scan, A4, US Letter); text recognition = VNRecognizeTextRequest in ScanEngine; password = PDFDocumentWriteOption user/owner password in PDFEngine; the only ad unit is the banner (BannerAdView), shown below the Documents list; Report an ad = AdReport in Sources/Ads.
