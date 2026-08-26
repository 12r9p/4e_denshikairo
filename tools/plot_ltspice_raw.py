#!/usr/bin/env python3
"""Small dependency-free LTspice raw-data plotter for report figures."""
import re
import struct
import sys
from pathlib import Path


def read_raw(path):
    data = Path(path).read_bytes()
    marker = "Binary:".encode("utf-16le")
    binary = data.find(marker)
    header = data[:binary].decode("utf-16le", errors="replace")
    nvar = int(re.search(r"No\. Variables:\s+(\d+)", header).group(1))
    npoint = int(re.search(r"No\. Points:\s+(\d+)", header).group(1))
    names = []
    in_vars = False
    for line in header.splitlines():
        if line.strip() == "Variables:":
            in_vars = True
            continue
        if in_vars:
            match = re.match(r"\s*\d+\s+(\S+)", line)
            if match:
                names.append(match.group(1))
    start = binary + len("Binary:\n".encode("utf-16le"))
    payload = data[start:]
    if len(payload) == npoint * nvar * 8:
        fmt = "<" + "d" * nvar
    elif len(payload) == npoint * (8 + (nvar - 1) * 4):
        fmt = "<d" + "f" * (nvar - 1)
    else:
        raise ValueError(f"unknown raw layout: {len(payload)} bytes")
    size = struct.calcsize(fmt)
    rows = [struct.unpack(fmt, payload[i * size:(i + 1) * size]) for i in range(npoint)]
    return names, rows


def esc(value):
    return value.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")


def plot(raw, out, series, title, x_label="解析点"):
    names, rows = read_raw(raw)
    indices = [names.index(name) for name in series]
    values = [[float(row[index]) for row in rows] for index in indices]
    # Transient raw data can contain a few non-monotonic time points; use the point index.
    width, height = 1100, 600
    left, right, top, bottom = 90, 30, 60, 75
    plot_w, plot_h = width - left - right, height - top - bottom
    ymin = min(min(v) for v in values)
    ymax = max(max(v) for v in values)
    if ymax == ymin:
        ymax += 1
    pad = (ymax - ymin) * 0.08
    ymin -= pad
    ymax += pad
    def x(i): return left + i * plot_w / max(1, len(rows) - 1)
    def y(v): return top + (ymax - v) * plot_h / (ymax - ymin)
    colors = ["#1464a0", "#d14", "#198754", "#7a3e9d", "#e07b00"]
    parts = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" viewBox="0 0 {width} {height}">',
             '<rect width="100%" height="100%" fill="white"/>',
             f'<text x="{width/2}" y="34" text-anchor="middle" font-size="22" font-family="sans-serif">{esc(title)}</text>']
    for tick in range(6):
        yy = top + tick * plot_h / 5
        val = ymax - tick * (ymax - ymin) / 5
        parts.append(f'<line x1="{left}" x2="{width-right}" y1="{yy:.1f}" y2="{yy:.1f}" stroke="#ddd"/>')
        parts.append(f'<text x="{left-10}" y="{yy+5:.1f}" text-anchor="end" font-size="14" font-family="sans-serif">{val:.3g}</text>')
    parts += [f'<line x1="{left}" x2="{left}" y1="{top}" y2="{height-bottom}" stroke="#333"/>',
              f'<line x1="{left}" x2="{width-right}" y1="{height-bottom}" y2="{height-bottom}" stroke="#333"/>',
              f'<text x="{width/2}" y="{height-20}" text-anchor="middle" font-size="16" font-family="sans-serif">{esc(x_label)}</text>']
    for n, vals in zip(series, values):
        points = " ".join(f"{x(i):.1f},{y(v):.1f}" for i, v in enumerate(vals))
        parts.append(f'<polyline fill="none" stroke="{colors[len(parts) % len(colors)]}" stroke-width="2" points="{points}"/>')
    for i, n in enumerate(series):
        xx = left + i * 180
        parts += [f'<line x1="{xx}" x2="{xx+25}" y1="{height-48}" y2="{height-48}" stroke="{colors[i]}" stroke-width="3"/>',
                  f'<text x="{xx+32}" y="{height-43}" font-size="14" font-family="sans-serif">{esc(n)}</text>']
    parts.append("</svg>")
    Path(out).write_text("\n".join(parts), encoding="utf-8")


if __name__ == "__main__":
    # raw, svg, title, comma-separated series
    plot(sys.argv[1], sys.argv[2], sys.argv[4].split(","), sys.argv[3])
