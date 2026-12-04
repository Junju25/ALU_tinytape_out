###############################################################################
# Created by write_sdc
# Fri Dec  4 00:48:41 2026
###############################################################################
current_design alu
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name __VIRTUAL_CLK__ -period 25.0000 
set_clock_uncertainty 0.2500 __VIRTUAL_CLK__
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {A[0]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {A[1]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {A[2]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {A[3]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {B[0]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {B[1]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {B[2]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {B[3]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[0]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[1]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[2]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[3]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[4]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[5]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[6]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[7]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {M}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {S[0]}]
set_input_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {S[1]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[0]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[1]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[2]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[3]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[4]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[5]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[6]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {IO_BUS[7]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[0]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[1]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[2]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[3]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[4]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[5]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[6]}]
set_output_delay 5.0000 -clock [get_clocks {__VIRTUAL_CLK__}] -add_delay [get_ports {Y[7]}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {IO_BUS[7]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[6]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[5]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[4]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[3]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[2]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[1]}]
set_load -pin_load 0.0334 [get_ports {IO_BUS[0]}]
set_load -pin_load 0.0334 [get_ports {Y[7]}]
set_load -pin_load 0.0334 [get_ports {Y[6]}]
set_load -pin_load 0.0334 [get_ports {Y[5]}]
set_load -pin_load 0.0334 [get_ports {Y[4]}]
set_load -pin_load 0.0334 [get_ports {Y[3]}]
set_load -pin_load 0.0334 [get_ports {Y[2]}]
set_load -pin_load 0.0334 [get_ports {Y[1]}]
set_load -pin_load 0.0334 [get_ports {Y[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {M}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {A[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {A[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {A[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {A[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {B[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {B[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {B[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {B[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[7]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[6]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[5]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[4]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {IO_BUS[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {S[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {S[0]}]
set_timing_derate -early 0.9500
set_timing_derate -late 1.0500
###############################################################################
# Design Rules
###############################################################################
set_max_transition 1.0000 [current_design]
set_max_fanout 16.0000 [current_design]
