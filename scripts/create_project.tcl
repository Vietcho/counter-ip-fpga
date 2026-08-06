#############################################################
# create_project.tcl
# Tai tao project Vivado tu source trong repo.
#
# Cach dung:
#   1) Mo Vivado -> Tools -> Run Tcl Script... -> chon file nay
#   hoac chay tu terminal (tai thu muc goc repo):
#      vivado -mode batch -source scripts/create_project.tcl
#
# Ket qua: tao thu muc counter_IP/ chua project .xpr da add san
#          source, testbench va constraint.
#############################################################

set proj_name  "counter_IP"
set part_name  "xc7a35tfgg484-1"
set top_name   "counter"
set sim_top    "counter_test"

# Thu muc goc repo = thu muc cha cua script nay
set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file dirname $script_dir]
set proj_dir   [file join $repo_root $proj_name]

if {[file exists $proj_dir]} {
    puts "ERROR: '$proj_dir' da ton tai. Xoa hoac doi ten truoc khi chay lai."
    return -code error "project directory exists"
}

create_project $proj_name $proj_dir -part $part_name
set_property target_language VHDL [current_project]

# ---- Design source ----------------------------------------
add_files -norecurse -fileset sources_1 [file join $repo_root counter.vhd]
set_property top $top_name [get_filesets sources_1]

# ---- Testbench (chi dung cho simulation) ------------------
add_files -norecurse -fileset sim_1 [file join $repo_root counter_test.vhd]
set_property top $sim_top [get_filesets sim_1]

# ---- Constraint ------------------------------------------
add_files -norecurse -fileset constrs_1 [file join $repo_root counter.xdc]

update_compile_order -fileset sources_1
update_compile_order -fileset sim_1

puts ""
puts "=========================================================="
puts " Da tao project: [file join $proj_dir $proj_name.xpr]"
puts " Part          : $part_name"
puts " Top module    : $top_name"
puts " Sim top       : $sim_top"
puts "=========================================================="
