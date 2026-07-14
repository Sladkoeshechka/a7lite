#!/bin/sh

# 
# Vivado(TM)
# runme.sh: a Vivado-generated Runs Script for UNIX
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
# 

if [ -z "$PATH" ]; then
  PATH=/mnt/main_1tb/xilinx/Vitis/2023.2/bin:/mnt/main_1tb/xilinx/Vivado/2023.2/ids_lite/ISE/bin/lin64:/mnt/main_1tb/xilinx/Vivado/2023.2/bin
else
  PATH=/mnt/main_1tb/xilinx/Vitis/2023.2/bin:/mnt/main_1tb/xilinx/Vivado/2023.2/ids_lite/ISE/bin/lin64:/mnt/main_1tb/xilinx/Vivado/2023.2/bin:$PATH
fi
export PATH

if [ -z "$LD_LIBRARY_PATH" ]; then
  LD_LIBRARY_PATH=
else
  LD_LIBRARY_PATH=:$LD_LIBRARY_PATH
fi
export LD_LIBRARY_PATH

HD_PWD='/home/tsymbalenko-dn/test_vivado/a7_lite_led/a7_lite_led.runs/ila_0_synth_1'
cd "$HD_PWD"

HD_LOG=runme.log
/bin/touch $HD_LOG

ISEStep="./ISEWrap.sh"
EAStep()
{
     $ISEStep $HD_LOG "$@" >> $HD_LOG 2>&1
     if [ $? -ne 0 ]
     then
         exit
     fi
}

EAStep vivado -log ila_0.vds -m64 -product Vivado -mode batch -messageDb vivado.pb -notrace -source ila_0.tcl
