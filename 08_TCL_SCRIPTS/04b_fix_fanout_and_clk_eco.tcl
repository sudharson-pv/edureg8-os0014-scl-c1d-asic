set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $WORKDIR/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib
read_db $WORKDIR/placement/edureg8_cts.odb
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

set db [ord::get_db]
set block [$db getChip]
set block [$block getBlock]
set m_cdri [$db findMaster CDRI01]
set m_del  [$db findMaster DELBUF]

proc split_net_loads {block net master_buf max_per_buf prefix} {
    set itms [$net getITerms]
    set loads {}
    foreach it $itms {
        if {[$it getIoType] == "INPUT"} {
            lappend loads $it
        }
    }
    set n [llength $loads]
    if {$n <= $max_per_buf} { return 0 }
    set idx 0
    set b_cnt 0
    while {$idx < $n} {
        set end [expr {min($idx + $max_per_buf - 1, $n - 1)}]
        set bname "${prefix}_b${b_cnt}"
        set nname "${prefix}_n${b_cnt}"
        set inst [odb::dbInst_create $block $master_buf $bname]
        set new_net [odb::dbNet_create $block $nname]
        set in_it [$inst findITerm "IN1"]
        $in_it connect $net
        set out_pin [expr {[$master_buf getName] == "CDRI01" ? "Q" : "OUT1"}]
        set out_it [$inst findITerm $out_pin]
        $out_it connect $new_net
        # Place near first load
        set first_it [lindex $loads $idx]
        set first_inst [$first_it getInst]
        set loc [$first_inst getLocation]
        $inst setLocation [lindex $loc 0] [lindex $loc 1]
        $inst setPlacementStatus PLACED
        for {set k $idx} {$k <= $end} {incr k} {
            set lit [lindex $loads $k]
            $lit disconnect
            $lit connect $new_net
        }
        incr b_cnt
        set idx [expr {$end + 1}]
    }
    return $b_cnt
}

# 1. Split the 5 4-way CDRI01 clock nodes into 2-way CDRI01 pairs
set clk_cnt 0
foreach cname {clkbuf_0_clk_iso clkbuf_2_0_0_clk_iso clkbuf_2_1_0_clk_iso clkbuf_2_2_0_clk_iso clkbuf_2_3_0_clk_iso} {
    set cinst [$block findInst $cname]
    if {$cinst != "NULL"} {
        set qit [$cinst findITerm "Q"]
        set net [$qit getNet]
        if {$net != "NULL"} {
            set added [split_net_loads $block $net $m_cdri 2 "s7clk_${cname}"]
            incr clk_cnt $added
        }
    }
}
puts "INFO: Added $clk_cnt CDRI01 clock split buffers"

# 2. Split all 50 internal logic fanout-violating nets (<= 2 loads per DELBUF)
set fan_pins {
    _0941_/OUT1 _1241_/Q _1242_/Q _1243_/Q _1244_/Q _1245_/Q _1246_/Q _1247_/Q _1248_/Q
    fanout1818/OUT1 fanout1523/OUT1 fanout1829/OUT1 _0907_/OUT1 wire1328/OUT1 wire1539/OUT1
    wire1544/OUT1 wire1547/OUT1 wire1549/OUT1 wire1551/OUT1 wire1553/OUT1 wire1555/OUT1
    wire1557/OUT1 wire1559/OUT1 wire1561/OUT1 wire2472/OUT1 wire464/OUT1 wire476/OUT1
    wire701/OUT1 _0924_/Q _0816_/Q _0819_/Q fanout1820/OUT1 _0813_/Q _0812_/Q
    _0766_/OUT1 fanout1828/OUT1 _0915_/Q _0757_/OUT1 _0919_/Q _0788_/OUT1 fanout1336/OUT1
    _0705_/OUT1 _0844_/OUT1 _0914_/Q fanout1821/OUT1 _0760_/OUT1 _0783_/OUT1 _0791_/OUT1
    _0874_/OUT1 _0815_/Q
}
set fan_cnt 0
set idx_p 0
foreach pspec $fan_pins {
    lassign [split $pspec "/"] iname pname
    set inst [$block findInst $iname]
    if {$inst != "NULL"} {
        set it [$inst findITerm $pname]
        if {$it != "NULL"} {
            set net [$it getNet]
            if {$net != "NULL"} {
                set max_l [expr {$iname in {"_0766_" "_0705_"} ? 1 : 2}]
                set added [split_net_loads $block $net $m_del $max_l "s7fan_${idx_p}"]
                incr fan_cnt $added
            }
        }
    }
    incr idx_p
}
puts "INFO: Added $fan_cnt DELBUF fanout split buffers"

set_placement_padding -global -left 750 -right 750
global_placement -density 0.65 -pad_left 750 -pad_right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}
check_placement -verbose

write_def $WORKDIR/placement/edureg8_cts.def
write_db  $WORKDIR/placement/edureg8_cts.odb
