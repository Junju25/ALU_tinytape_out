# Cargar biblioteca de celdas SKY130
read_liberty dependencies/pdks/sky130A/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__ss_100C_1v60.lib

# Cargar netlist de la ALU
read_verilog verilog/gl/alu.v
link_design alu

# Cargar elementos parasitos
read_spef signoff/alu/openlane-signoff/spef/alu.max.spef

# Seleccionar entradas y salidas
set entradas [get_ports {A* B* M S*}]
set salidas [get_ports {Y* IO_BUS* OEB_FLAGS}]

# Reloj virtual para establecer restricciones
create_clock -name virtual_clk -period 25

set_input_delay -clock virtual_clk 0 $entradas
set_output_delay -clock virtual_clk 0 $salidas

# Condiciones electricas de prueba
set_input_transition 0.1 $entradas
set_load 0.01 $salidas

# Reportes
report_units
report_checks -from $entradas -to $salidas -path_delay max -group_count 3 -digits 3
report_worst_slack -max
report_tns
report_parasitic_annotation -report_unannotated
report_checks -from [get_ports M] \
-to [get_ports OEB_FLAGS] \
-path_delay max -digits 3
