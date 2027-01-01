vlib work    
vlog *.v
vsim -voptargs=+acc work.System_tb
do wave.do
run -all