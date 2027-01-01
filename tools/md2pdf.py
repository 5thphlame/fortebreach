#!/usr/bin/env python3
"""Convert a markdown report to PDF using weasyprint."""
import sys
from pathlib import Path

try:
    import markdown
    from weasyprint import HTML
except ImportError:
    print("Install deps: pip install markdown weasyprint", file=sys.stderr)
    sys.exit(1)

def convert(md_path: Path, pdf_path: Path) -> None:
    text = md_path.read_text(encoding="utf-8")
    html = markdown.markdown(text, extensions=["tables", "fenced_code"])
    HTML(string=html).write_pdf(str(pdf_path))
    print(f"Wrote {pdf_path}")

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: md2pdf.py <input.md> <output.pdf>", file=sys.stderr)
        sys.exit(1)
    convert(Path(sys.argv[1]), Path(sys.argv[2]))
