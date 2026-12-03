set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $WORKDIR/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib
read_db $WORKDIR/placement/edureg8_cts.odb
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

set db [ord::get_db]
set block [[$db getChip] getBlock]
set m_del [$db findMaster DELBUF]

proc add_delbuf_group {block net master_buf loads prefix} {
    set bname "${prefix}_b"
    set nname "${prefix}_n"
    set inst [odb::dbInst_create $block $master_buf $bname]
    set new_net [odb::dbNet_create $block $nname]
    [$inst findITerm "IN1"] connect $net
    [$inst findITerm "OUT1"] connect $new_net
    set first_inst [[lindex $loads 0] getInst]
    set loc [$first_inst getLocation]
    $inst setLocation [lindex $loc 0] [lindex $loc 1]
    $inst setPlacementStatus PLACED
    foreach lit $loads {
        $lit disconnect
        $lit connect $new_net
    }
}

set fan_pins {
    fanout1172/OUT1 _0600_/OUT1 fanout677/OUT1 fanout602/OUT1 fanout1439/OUT1
    _0941_/OUT1 fanout1431/OUT1 _0674_/OUT1 _1049_/OUT1 _1051_/OUT1
    fanout1438/OUT1 _0993_/OUT1 _0738_/OUT1 _1241_/Q _1242_/Q
    _1243_/Q _1244_/Q _1245_/Q _1246_/Q _1247_/Q
    _1248_/Q fanout1429/OUT1 _0862_/OUT1 fanout1067/OUT1 _0806_/Q
    fanout1433/OUT1 _0936_/OUT1 _0824_/OUT1 fanout1432/OUT1
}

set added_cnt 0
set idx 0
foreach pspec $fan_pins {
    lassign [split $pspec "/"] iname pname
    set inst [$block findInst $iname]
    if {$inst == "NULL"} { incr idx; continue }
    set net [[$inst findITerm $pname] getNet]
    if {$net == "NULL"} { incr idx; continue }
    set loads {}
    set invr_loads {}
    foreach lit [$net getITerms] {
        if {[$lit getIoType] == "INPUT"} {
            set lm [[[$lit getInst] getMaster] getName]
            if {$lm == "INVR04"} {
                lappend invr_loads $lit
            } else {
                lappend loads $lit
            }
        }
    }
    if {[llength $invr_loads] > 0} {
        # Buffer INVR04 load with 1 DELBUF so driver sees 0.31 + internal <= 4.0 and DELBUF sees 3.44 <= 4.0
        add_delbuf_group $block $net $m_del $invr_loads "s8fan_${idx}_inv"
        incr added_cnt
    } elseif {[llength $loads] >= 2} {
        # Split into groups of <= 2 (or 1 for NOR200)
        set max_g [expr {[[$inst getMaster] getName] == "NOR200" ? 1 : 2}]
        set k 0
        set g 0
        while {$k < [llength $loads]} {
            set end [expr {min($k + $max_g - 1, [llength $loads] - 1)}]
            set sub [lrange $loads $k $end]
            add_delbuf_group $block $net $m_del $sub "s8fan_${idx}_g${g}"
            incr added_cnt
            incr g
            set k [expr {$end + 1}]
        }
    }
    incr idx
}
puts "INFO: Stage 8 incremental fanout ECO added $added_cnt DELBUF buffers"

set_placement_padding -global -left 750 -right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}
check_placement -verbose

write_def $WORKDIR/placement/edureg8_cts.def
write_db  $WORKDIR/placement/edureg8_cts.odb
