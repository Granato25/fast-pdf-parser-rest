# PDF to JSON via REST (curl & Postman)

Minimal examples to upload a PDF and get structured JSON back.

## Use cases
- **Automated Invoicing**: Extract totals and dates from PDF invoices in bash scripts.
- **Bank Statements**: Parse tables from statements without complex libraries.
- **CI/CD Pipelines**: Validate PDF content generation in automated tests.

## curl Example

```bash
curl -X POST \
  -H "x-rapidapi-key: YOUR_API_KEY" \
  -H "x-rapidapi-host: ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com" \
  -F "file=@./invoice.pdf" \
  "https://ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com/parse"
```

## Postman

1. Import `postman_collection.json`.
2. Set Environment Variables:
   - `FASTPDF_API_KEY`: Your RapidAPI key.
   - `FASTPDF_ENDPOINT`: `https://ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com/parse`
3. Select a file in the Body -> form-data -> file tab.
4. Send.

## Why not local parsing?

- **Tables & Invoices**: Local tools (like `pdftotext`) often lose layout information, making table extraction impossible.
- **Malformed PDFs**: Basic parsers crash on files with slight corruption; hosted engines usually recover.
- **Memory Leaks**: Parsing large PDFs in serverless functions (AWS Lambda) often hits memory limits.

## API Key

An API key is required.
👉 **[Get a Free API Key on RapidAPI](https://rapidapi.com/nathanffm/api/ultra-fast-pdf-to-json-bounding-boxes)**
