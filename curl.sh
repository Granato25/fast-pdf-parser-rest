#!/bin/bash

# Example 1: explicit values
curl -X POST \
  -H "x-rapidapi-key: YOUR_API_KEY" \
  -H "x-rapidapi-host: ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com" \
  -F "file=@./invoice.pdf" \
  "https://ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com/parse"

# Example 2: environment variables
# export FASTPDF_API_KEY=your_key
# export FASTPDF_ENDPOINT=https://ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com/parse

curl -X POST \
  -H "x-rapidapi-key: $FASTPDF_API_KEY" \
  -H "x-rapidapi-host: ultra-fast-pdf-to-json-bounding-boxes.p.rapidapi.com" \
  -F "file=@./invoice.pdf" \
  "$FASTPDF_ENDPOINT"
