# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct C:\Users\domev\ECE520\final_project_520\motor_vitis\motor_plat\platform.tcl
# 
# OR launch xsct and run below command.
# source C:\Users\domev\ECE520\final_project_520\motor_vitis\motor_plat\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {motor_plat}\
-hw {C:\Users\domev\ECE520\final_project_520\dispenser_wrapper.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -out {C:/Users/domev/ECE520/final_project_520/motor_vitis}

platform write
platform generate -domains 
platform active {motor_plat}
domain active {zynq_fsbl}
bsp reload
bsp reload
platform generate
