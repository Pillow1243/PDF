#!/usr/bin/env python3
"""Generate the Phase 0 fixture PDF corpus.

Produces small, valid, hand-built PDFs (no external deps) so the repo carries
real files from day one. These fixtures back the fake PdfEngine in Phase 0 and
become the engine test corpus in Phases 1-4.
"""
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "test", "fixtures")
os.makedirs(OUT, exist_ok=True)


def build_pdf(pages, title, author, producer="Bargon fixture generator"):
    """pages: list of list-of-strings (lines of text per page)."""
    objects = []  # (number, bytes)

    def add(body: bytes) -> int:
        objects.append(body)
        return len(objects)

    # 1: catalog, 2: pages, then per page: page obj + content obj, font last.
    page_ids = []
    content_ids = []
    for _ in pages:
        page_ids.append(None)
        content_ids.append(None)

    font_id = None
    catalog_id = 1
    pages_id = 2
    next_id = 3

    # reserve ids
    page_obj_ids = []
    content_obj_ids = []
    for _ in pages:
        page_obj_ids.append(next_id); next_id += 1
        content_obj_ids.append(next_id); next_id += 1
    font_id = next_id; next_id += 1

    kids = " ".join(f"{i} 0 R" for i in page_obj_ids)
    bodies = {}
    bodies[catalog_id] = b"<< /Type /Catalog /Pages 2 0 R >>"
    bodies[pages_id] = f"<< /Type /Pages /Kids [{kids}] /Count {len(pages)} >>".encode()

    for idx, lines in enumerate(pages):
        pid = page_obj_ids[idx]
        cid = content_obj_ids[idx]
        bodies[pid] = (
            f"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] "
            f"/Resources << /Font << /F1 {font_id} 0 R >> >> /Contents {cid} 0 R >>"
        ).encode()
        stream_lines = ["BT /F1 18 Tf 56 780 Td"]
        y = 0
        for ln in lines:
            esc = ln.replace("\\", "\\\\").replace("(", "\\(").replace(")", "\\)")
            if y == 0:
                stream_lines.append(f"({esc}) Tj")
            else:
                stream_lines.append(f"0 -26 Td ({esc}) Tj")
            y += 1
        stream_lines.append("ET")
        stream = "\n".join(stream_lines).encode("latin-1")
        bodies[cid] = b"<< /Length %d >>\nstream\n%s\nendstream" % (len(stream), stream)

    bodies[font_id] = b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>"

    info = (
        f"<< /Title ({title}) /Author ({author}) /Producer ({producer}) "
        f"/Creator (Bargon) >>"
    ).encode("latin-1")
    info_id = next_id; next_id += 1
    bodies[info_id] = info

    out = bytearray(b"%PDF-1.4\n")
    offsets = {}
    for oid in sorted(bodies):
        offsets[oid] = len(out)
        out += f"{oid} 0 obj\n".encode() + bodies[oid] + b"\nendobj\n"
    xref_pos = len(out)
    max_id = max(bodies)
    out += f"xref\n0 {max_id + 1}\n".encode()
    out += b"0000000000 65535 f \n"
    for oid in range(1, max_id + 1):
        out += f"{offsets[oid]:010d} 00000 n \n".encode()
    out += (
        f"trailer\n<< /Size {max_id + 1} /Root 1 0 R /Info {info_id} 0 R >>\n"
        f"startxref\n{xref_pos}\n%%EOF\n"
    ).encode()
    return bytes(out)


def main():
    sample_pages = [
        ["Bargon sample document", "Page one of the fixture corpus.", "The quick brown fox jumps over the lazy dog."],
        ["Second page", "Merge, split, rotate and compress all run", "against this file in the test suite."],
        ["Third page", "A calm error is better than a crash.", "Malformed input must never take the app down."],
        ["Fourth page", "Offline first. No account, no ads, no telemetry.", "Your documents never leave the device."],
        ["Fifth page", "End of the sample fixture.", "Paper, kept in order."],
    ]
    with open(os.path.join(OUT, "sample.pdf"), "wb") as f:
        f.write(build_pdf(sample_pages, "Bargon sample", "Byte Force"))

    one_page = [["Single page fixture.", "Used by widget tests for the viewer."]]
    with open(os.path.join(OUT, "single.pdf"), "wb") as f:
        f.write(build_pdf(one_page, "Single page", "Byte Force"))

    # Persian fixture: text stored as UTF-16BE hex strings (valid PDF, shaping
    # is a Phase 4 concern; the file itself must parse).
    fa_lines = ["سند نمونه برگون", "صفحه اول", "متن فارسی برای آزمایش"]
    # Build with hex strings to keep the file ASCII-safe.
    def build_fa():
        bodies = {}
        bodies[1] = b"<< /Type /Catalog /Pages 2 0 R >>"
        bodies[2] = b"<< /Type /Pages /Kids [3 0 R] /Count 1 >>"
        bodies[3] = (b"<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] "
                     b"/Resources << /Font << /F1 5 0 R >> >> /Contents 4 0 R >>")
        hexstr = "".join(f"<{ln.encode('utf-16-be').hex().upper()}>" for ln in fa_lines)
        stream = f"BT /F1 18 Tf 56 780 Td {hexstr} Tj ET".encode()
        bodies[4] = b"<< /Length %d >>\nstream\n%s\nendstream" % (len(stream), stream)
        bodies[5] = b"<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>"
        bodies[6] = "<< /Title (Persian fixture) /Author (Byte Force) >>".encode()
        out = bytearray(b"%PDF-1.4\n")
        offsets = {}
        for oid in sorted(bodies):
            offsets[oid] = len(out)
            out += f"{oid} 0 obj\n".encode() + bodies[oid] + b"\nendobj\n"
        xref_pos = len(out)
        out += b"xref\n0 7\n0000000000 65535 f \n"
        for oid in range(1, 7):
            out += f"{offsets[oid]:010d} 00000 n \n".encode()
        out += (f"trailer\n<< /Size 7 /Root 1 0 R /Info 6 0 R >>\n"
                f"startxref\n{xref_pos}\n%%EOF\n").encode()
        return bytes(out)

    with open(os.path.join(OUT, "persian.pdf"), "wb") as f:
        f.write(build_fa())

    for name in ("sample.pdf", "single.pdf", "persian.pdf"):
        p = os.path.join(OUT, name)
        with open(p, "rb") as f:
            head = f.read(8)
        print(f"{name}: {os.path.getsize(p)} bytes, header={head!r}")


if __name__ == "__main__":
    main()
