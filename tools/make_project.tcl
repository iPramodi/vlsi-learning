# makes (or opens) a vivado project for one topic folder
# design files = *.v, testbenches = tb_*.v (linked, not copied)
# usage: vivado -source tools/make_project.tcl -tclargs <folder>

set dir  [file normalize [lindex $argv 0]]
set name "project_[file tail $dir]"
set xpr  "$dir/$name/$name.xpr"

if {[file exists $xpr]} {
    open_project $xpr
    return
}

# artix-7 on the nexys a7-100t
create_project $name "$dir/$name" -part xc7a100tcsg324-1

set tbs  [glob -nocomplain -directory $dir tb_*.v]
set srcs {}
foreach f [glob -nocomplain -directory $dir *.v] {
    if {[lsearch -exact $tbs $f] < 0} { lappend srcs $f }
}

if {[llength $srcs]} { add_files -norecurse $srcs }
if {[llength $tbs]} {
    add_files -fileset sim_1 -norecurse $tbs
    set_property top [file rootname [file tail [lindex $tbs 0]]] [get_filesets sim_1]
    set_property -name {xsim.simulate.runtime} -value {all} -objects [get_filesets sim_1]
}
update_compile_order -fileset sources_1
puts "project ready: $xpr"
