# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\domev\ECE520\final_project_520\bird_feeder_vitis\bird_feeder_plat\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\domev\ECE520\final_project_520\bird_feeder_vitis\bird_feeder_plat\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {bird_feeder_plat}\
-hw {C:\Users\domev\ECE520\final_project_520\dispenser_wrapper2.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Users/domev/ECE520/final_project_520/bird_feeder_vitis}

platform write
platform generate -domains 
platform active {bird_feeder_plat}
domain active {zynq_fsbl}
bsp reload
platform generate
platform generate
