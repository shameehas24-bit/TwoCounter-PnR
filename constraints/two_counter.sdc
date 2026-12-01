set sdc_version 2.1

set_units -time ns -resistance MOhm -capacitance fF -voltage V -current uA

create_clock -name clk \
    -period 10.0 \
    -waveform {0 5} \
    [get_ports clk]

set_clock_uncertainty 0.1 [get_clocks clk]
