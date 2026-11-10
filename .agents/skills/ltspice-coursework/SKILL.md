---
name: ltspice-coursework
description: "Complete electronics coursework with LTspice schematics and simulations, native LTspice figures, and Typst reports. Use when solving or documenting circuit assignments."
---

# LTspice Coursework

Use this workflow for circuit assignments in this repository. Follow the assignment sheet's requirements and the user's current preferences first.

## Workflow

1. Read the assignment source and identify each required circuit, analysis, result, and report deliverable. Keep the supplied circuit/task numbering and terminology accurate.
2. Make a separate LTspice `.asc` file for each distinct circuit being analyzed. Build and run the circuit in LTspice; inspect the schematic and simulation results before reporting conclusions.
3. Use LTspice's own schematic and waveform views for report figures. Export or print them from LTspice, preferably landscape for circuit diagrams and plots. Do not redraw a schematic or recreate a plot in another tool and present it as an LTspice capture.
4. Prefer explicit wires for student-facing signal connections. In this repository, connect named inputs such as A and B with visible wires instead of using matching net labels to hide long connections. Reposition sources and components to make routes readable; avoid crossings that imply ambiguous junctions. Keep supplies and grounds clear.
5. Lay out schematics with readable text, separation between labels/components, and enough page margin. Crop excess blank page around a genuine LTspice export when useful, while retaining all circuit content and a small margin.
6. In waveform views, include the relevant input and output traces, make the time and voltage axes readable, and use a wide aspect ratio. State the tested conditions and verify that plotted results support the report's claims.
7. Write the report in Typst when requested. Use the LTspice exports, explain the circuit and analysis, and include calculations/truth tables only when relevant to the assignment. Compile the PDF and visually inspect every page for clipping, legibility, spacing, and figure placement.
8. If the user requests commits per task or stage, commit each completed stage separately. Stage only files for that stage; inspect Git status first and preserve unrelated changes and generated files.

Use computer interaction for LTspice when available, especially for schematic layout, analysis, and native figure export. If LTspice output or the assignment requirements are unavailable, report that limitation rather than substituting simulated-looking figures or unverified claims.
