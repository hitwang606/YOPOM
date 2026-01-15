#!/bin/bash

Controller_DIR="${HOME}/workspace/YOPO/Controller"
Simulator_DIR="${HOME}/workspace/YOPO/Simulator"
YOPOplanner_DIR="${HOME}/workspace/YOPO/YOPO"
echo "Controller_DIR: ${Controller_DIR}"
echo "Simulator_DIR: ${Simulator_DIR}"
echo "YOPOplanner_DIR: ${YOPOplanner_DIR}"


source ${Controller_DIR}/devel/setup.bash
sleep 1.5s
gnome-terminal -t "controller" -x bash -c "roslaunch so3_quadrotor_simulator simulator_attitude_control.launch;exec bash;"

source ${Simulator_DIR}/devel/setup.bash
sleep 1.5s
gnome-terminal -t "simulator" -x bash -c "cd ${Simulator_DIR} && source devel/setup.bash && rosrun sensor_simulator sensor_simulator_cuda;exec bash;"

source ${YOPOplanner_DIR}/devel/setup.bash
sleep 1.5s
gnome-terminal -t "yopoplanner1" -x bash -c "cd ${YOPOplanner_DIR}; exec bash;"


source ${YOPOplanner_DIR}/devel/setup.bash
sleep 1.5s
gnome-terminal -t "yopoplanner2" -x bash -c "cd ${YOPOplanner_DIR} && rviz -d yopo.rviz;exec bash;"


