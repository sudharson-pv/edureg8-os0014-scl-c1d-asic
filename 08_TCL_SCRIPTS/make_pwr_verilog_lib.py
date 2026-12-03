#!/usr/bin/env python3
"""
Generates a supply-aware Verilog library (simulation/c1d_pwr_sim.v) from PDK c1d.v
so post-route power-aware netlists (routing/edureg8_eco_route_pwr.v with .VDD/.VSS
connections) can be simulated in Icarus Verilog with genuine rail checking (output
forces X if VDD !== 1'b1 or VSS !== 1'b0).
"""
import re

C1D_V   = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/verilog/c1d.v"
OUT_V   = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/simulation/c1d_pwr_sim.v"

def main():
    txt = open(C1D_V).read()
    # Keep UDPs intact, wrap each standard cell module with VDD/VSS pins + supply gating
    # Simpler & 100% exact: rename each PDK cell module `NAME` -> `NAME_nopwr`,
    # and emit `module NAME ( <orig_ports>, input VDD, input VSS );` that instantiates
    # `NAME_nopwr` when VDD===1'b1 && VSS===1'b0 (else outputs X).
    # Note: keep OPAD* / IPAD* untouched (or provide both).
    out = ["`timescale 1ns/1ps"]
    # Extract UDP blocks first
    for m in re.finditer(r"(primitive\s+.*?endprimitive)", txt, re.S):
        out.append(m.group(1))

    # Extract modules
    for m in re.finditer(r"module\s+(\w+)\s*\((.*?)\)\s*;(.*?)endmodule", txt, re.S):
        mname = m.group(1)
        ports_raw = [p.strip() for p in m.group(2).split(",") if p.strip()]
        body = m.group(3)
        if mname.startswith("OPAD") or mname.startswith("IPAD"):
            out.append(f"module {mname} ({m.group(2)});\n{body}\nendmodule")
            continue
        # Find outputs in body
        outs = []
        for om in re.finditer(r"^\s*output\s+(?:reg\s+|wire\s+)?([^;]+);", body, re.M):
            for p in om.group(1).split(","):
                outs.append(p.strip())
        ins = [p for p in ports_raw if p not in outs]

        out.append(f"module {mname}_core ({m.group(2)});\n{body}\nendmodule")
        pwr_ports = ", ".join(ports_raw + ["VDD", "VSS"])
        out.append(f"module {mname} ({pwr_ports});")
        for p in outs:
            out.append(f"  output {p};")
        for p in ins:
            out.append(f"  input {p};")
        out.append("  input VDD, VSS;")
        out.append("  wire pwr_ok = (VDD === 1'b1) && (VSS === 1'b0);")
        conn = []
        for p in outs:
            out.append(f"  wire _{p}_int;")
            out.append(f"  assign {p} = pwr_ok ? _{p}_int : 1'bx;")
            conn.append(f".{p}(_{p}_int)")
        for p in ins:
            conn.append(f".{p}({p})")
        out.append(f"  {mname}_core u_impl ({', '.join(conn)});")
        out.append("endmodule")

    with open(OUT_V, "w") as f:
        f.write("\n".join(out) + "\n")
    print(f"INFO: Wrote supply-aware simulation library {OUT_V}")

if __name__ == "__main__":
    main()

