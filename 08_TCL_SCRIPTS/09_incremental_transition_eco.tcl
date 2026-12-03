set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $WORKDIR/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib
read_db $WORKDIR/placement/edureg8_cts.odb
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

set db [ord::get_db]
set block [[$db getChip] getBlock]
set m_mx201b [$db findMaster MX201B]
set m_invr01 [$db findMaster INVR01]

if {$m_mx201b == "NULL" || $m_invr01 == "NULL"} {
    puts "ERROR: Missing MX201B or INVR01 master!"
    exit 1
}

set logfp [open "$WORKDIR/reports/stage9_eco_change_log.csv" w]
puts $logfp "eco_id,orig_inst,orig_cell,new_inst_1,new_cell_1,new_inst_2,new_cell_2,a0_net,d0_net,d1_net,out_net,x_dbu,y_dbu"

set mx_insts {}
foreach inst [$block getInsts] {
    if {[[$inst getMaster] getName] eq "MX2101"} {
        lappend mx_insts $inst
    }
}

puts "INFO: Found [llength $mx_insts] MX2101 instances to replace with MX201B + INVR01."
set idx 0
foreach inst $mx_insts {
    incr idx
    set iname [$inst getName]
    set loc [$inst getLocation]
    set x [lindex $loc 0]
    set y [lindex $loc 1]
    set orient [$inst getOrient]

    set n_a0  [[$inst findITerm "A0"] getNet]
    set n_d0  [[$inst findITerm "D0"] getNet]
    set n_d1  [[$inst findITerm "D1"] getNet]
    set n_out [[$inst findITerm "OUT1"] getNet]

    # Disconnect and delete original MX2101
    foreach it [$inst getITerms] { $it disconnect }
    odb::dbInst_destroy $inst

    # Create MX201B + INVR01
    set mx_new [odb::dbInst_create $block $m_mx201b "${iname}_mx201b"]
    set inv_new [odb::dbInst_create $block $m_invr01 "${iname}_inv"]
    set mid_net [odb::dbNet_create $block "${iname}_mx_outb"]

    [$mx_new findITerm "A0"] connect $n_a0
    [$mx_new findITerm "D0"] connect $n_d0
    [$mx_new findITerm "D1"] connect $n_d1
    [$mx_new findITerm "OUTB"] connect $mid_net

    [$inv_new findITerm "IN1"] connect $mid_net
    [$inv_new findITerm "OUT1"] connect $n_out

    $mx_new setLocation $x $y
    $mx_new setOrient $orient
    $mx_new setPlacementStatus PLACED

    $inv_new setLocation [expr {$x + 1000}] $y
    $inv_new setOrient $orient
    $inv_new setPlacementStatus PLACED

    puts $logfp "$idx,$iname,MX2101,${iname}_mx201b,MX201B,${iname}_inv,INVR01,[$n_a0 getName],[$n_d0 getName],[$n_d1 getName],[$n_out getName],$x,$y"
}
close $logfp

add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
global_connect

set_placement_padding -global -left 750 -right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}

write_db $WORKDIR/placement/edureg9_cts.odb
write_def $WORKDIR/placement/edureg9_cts.def
puts "INFO: Stage 9 incremental transition ECO complete ($idx MX2101 -> MX201B+INVR01)."
exit
