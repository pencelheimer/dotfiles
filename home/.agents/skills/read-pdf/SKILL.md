---
name: read-pdf
description: Read and extract plaintext from PDF files while preserving physical layout, columns, and tables using `pdftotext -layout`. Use when reading, inspecting, searching, or converting PDF documents.
---

# Read PDF as Plaintext (`pdftotext -layout`)

This skill guides extracting and reading plaintext from PDF documents using Poppler's `pdftotext` utility with the `-layout` flag.

## Why `-layout` Matters

By default, `pdftotext` extracts text in the order it appears in the PDF content stream, which often breaks multi-column text, merges adjacent table cells, and scrambles form fields. 

Using `-layout`:
- Maintains original physical layout and spatial alignment.
- Keeps multi-column articles in readable parallel or sequenced visual columns.
- Preserves tabular structures, headers, signatures, and indentations.

---

## Quick Start / Direct CLI Commands

Run these directly via the `bash` tool.

### 1. Check Document Info & Page Count First
Always check document length first to avoid blowing past context or tool output limits:
```bash
pdfinfo "document.pdf"
# Or just get the page count:
pdfinfo "document.pdf" | grep "Pages:"
```

### 2. Read to Standard Output (Stdout)
To print directly to stdout (use `-` as the target file):
```bash
# Read entire document to stdout
pdftotext -layout "document.pdf" -

# Read without form-feed (^L / \x0c) page break characters
pdftotext -layout -nopgbrk "document.pdf" -
```

### 3. Read Specific Page Range (Recommended for Large PDFs)
Use `-f` (first page) and `-l` (last page) to inspect targeted sections or read in chunks:
```bash
# Read pages 1 through 5
pdftotext -layout -f 1 -l 5 "document.pdf" -

# Read a single page (e.g., page 3)
pdftotext -layout -f 3 -l 3 "document.pdf" -
```

### 4. Large Documents: Convert to File & Read with `read` Tool
For documents over ~10-15 pages, dumping the entire output to stdout can hit the 50KB / 2000-line tool truncation limit. Instead, dump to a temporary file and read in blocks:
```bash
# Convert entire PDF to a text file
pdftotext -layout "document.pdf" /tmp/extracted.txt
```
Then use the harness `read` tool:
- `read path="/tmp/extracted.txt" offset=1 limit=200`

---

## Useful Flags & Options

| Flag | Purpose | Example |
|---|---|---|
| `-layout` | Preserve physical layout, columns, and spacing | `pdftotext -layout doc.pdf -` |
| `-f <int>` | First page to convert | `-f 5` |
| `-l <int>` | Last page to convert | `-l 10` |
| `-nopgbrk` | Suppress form feed (`\x0c` / `^L`) page breaks | `-nopgbrk` |
| `-enc UTF-8` | Explicitly enforce UTF-8 character encoding | `-enc UTF-8` |
| `-colspacing <fp>` | Spacing threshold before creating a column (default: 0.7) | `-colspacing 0.3` |
| `-remove-hyphens <mode>` | Handle line-end hyphens (`none`, `soft`, `all`) | `-remove-hyphens all` |
| `-upw <password>` | User password for encrypted PDFs | `-upw "secret"` |

---

## Common Scenarios & Edge Cases

### Searching within a PDF
Extract and pipe through `grep` or `ripgrep`:
```bash
pdftotext -layout "document.pdf" - | grep -i -C 3 "search term"
```

### Tables or Columns Merging Together
If two columns are unintentionally merged into one, decrease `-colspacing` (e.g. `0.3` or `0.5`):
```bash
pdftotext -layout -colspacing 0.3 "table.pdf" -
```

### Scanned PDFs (Images Only)
If `pdftotext` yields empty output or only whitespace/newlines, the PDF contains raster images without an embedded text layer (no OCR). In that case, `pdftotext` cannot extract text; an OCR pipeline (e.g. `tesseract` / `ocrmypdf`) or visual inspection is required.
