#-- Lattice Semiconductor Corporation Ltd.
#-- Synplify OEM project file

#device options
set_option -technology ECP5U
set_option -part LFE5U_45F
set_option -package BG381C
set_option -speed_grade -6

#compilation/mapping options
set_option -symbolic_fsm_compiler true
set_option -resource_sharing true

#use verilog 2001 standard option
set_option -vlog_std v2001

#map options
set_option -frequency 200
set_option -maxfan 1000
set_option -auto_constrain_io 0
set_option -disable_io_insertion false
set_option -retiming false; set_option -pipe true
set_option -force_gsr false
set_option -compiler_compatible 0
set_option -dup false

set_option -default_enum_encoding default

#simulation options


#timing analysis options



#automatic place and route (vendor) options
set_option -write_apr_constraint 1

#synplifyPro options
set_option -fix_gated_and_generated_clocks 1
set_option -update_models_cp 0
set_option -resolve_multiple_driver 0


set_option -seqshift_no_replicate 0

#-- add_file options
add_file -vhdl {C:/lscc/diamond/3.14/cae_library/synthesis/vhdl/ecp5u.vhd}
add_file -vhdl -lib "work" {C:/Users/ResTIC16/Documents/aulafpga/Aula_09092025/Aula_Contador_6bits/Arquivos/Contador_6bits.vhd}

#-- top module name
set_option -top_module blink_dois_contadores

#-- set result format/file last
project -result_file {C:/Users/ResTIC16/Documents/aula placa fpga/blink_VHDL/impl1/ledC_impl1.edi}

#-- error message log file
project -log_file {ledC_impl1.srf}

#-- set any command lines input by customer


#-- run Synplify with 'arrange HDL file'
project -run hdl_info_gen -fileorder
project -run
