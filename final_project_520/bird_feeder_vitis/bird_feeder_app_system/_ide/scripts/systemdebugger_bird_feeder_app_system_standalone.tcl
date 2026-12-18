# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: C:\Users\domev\ECE520\final_project_520\bird_feeder_vitis\bird_feeder_app_system\_ide\scripts\systemdebugger_bird_feeder_app_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source C:\Users\domev\ECE520\final_project_520\bird_feeder_vitis\bird_feeder_app_system\_ide\scripts\systemdebugger_bird_feeder_app_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent Zybo Z7 210351BE7AB6A" && level==0 && jtag_device_ctx=="jsn-Zybo Z7-210351BE7AB6A-13722093-0"}
fpga -file C:/Users/domev/ECE520/final_project_520/bird_feeder_vitis/bird_feeder_app/_ide/bitstream/dispenser_wrapper2.bit
targets -set -nocase -filter {name =~"APU*"}
loadhw -hw C:/Users/domev/ECE520/final_project_520/bird_feeder_vitis/bird_feeder_plat/export/bird_feeder_plat/hw/dispenser_wrapper2.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*"}
source C:/Users/domev/ECE520/final_project_520/bird_feeder_vitis/bird_feeder_app/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0"}
dow C:/Users/domev/ECE520/final_project_520/bird_feeder_vitis/bird_feeder_app/Debug/bird_feeder_app.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0"}
con
