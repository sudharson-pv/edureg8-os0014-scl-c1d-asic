set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $WORKDIR/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib
read_db $WORKDIR/routing/edureg8_eco_route.odb
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

set db [ord::get_db]
set block [[$db getChip] getBlock]

set fan_pins {
    fanout1172/OUT1 _0600_/OUT1 fanout677/OUT1 fanout602/OUT1 fanout1439/OUT1
    _0941_/OUT1 fanout1431/OUT1 _0674_/OUT1 _1049_/OUT1 _1051_/OUT1
    fanout1438/OUT1 _0993_/OUT1 _0738_/OUT1 _1241_/Q _1242_/Q
    _1243_/Q _1244_/Q _1245_/Q _1246_/Q _1247_/Q
    _1248_/Q fanout1429/OUT1 _0862_/OUT1 fanout1067/OUT1 _0806_/Q
    fanout1433/OUT1 _0936_/OUT1 _0824_/OUT1 fanout1432/OUT1
}

set fp [open "$WORKDIR/reports/stage8_fanout_raw.txt" w]
set idx 1
foreach pspec $fan_pins {
    lassign [split $pspec "/"] iname pname
    set inst [$block findInst $iname]
    set master [[$inst getMaster] getName]
    set loc [$inst getLocation]
    set x_um [expr {[lindex $loc 0] / 1000.0}]
    set y_um [expr {[lindex $loc 1] / 1000.0}]
    set it [$inst findITerm $pname]
    set net [$it getNet]
    set net_name [$net getName]
    set loads {}
    foreach lit [$net getITerms] {
        if {[$lit getIoType] == "INPUT"} {
            set linst [$lit getInst]
            set lm [[$linst getMaster] getName]
            lappend loads "[$linst getName]/[[$lit getMTerm] getName]($lm)"
        }
    }
    puts $fp "$idx|$iname|$master|$pname|$net_name|[llength $loads]|$x_um,$y_um|[join $loads {; }]"
    incr idx
}
close $fp
puts "Wrote stage8_fanout_raw.txt"
