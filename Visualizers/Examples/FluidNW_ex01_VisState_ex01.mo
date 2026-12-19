within FluidSystemComponents.Visualizers.Examples;

model FluidNW_ex01_VisState_ex01
  extends Modelica.Icons.Example;
  //--------------------
  import units = Modelica.Units.SI;
  //--------------------
  package fluid1 = Modelica.Media.Air.DryAirNasa;
  //--------------------
  parameter FluidSystemComponents.Visualizers.Types.SwitchVisState switchVisContour = FluidSystemComponents.Visualizers.Types.SwitchVisState.p;
  parameter units.Pressure pContourMin = 100*1000 "";
  parameter units.Pressure pContourMax = 1000*1000 "";
  parameter units.Temperature TcontourMin(displayUnit = "K") = 500 "";
  parameter units.Temperature TcontourMax(displayUnit = "K") = 800 "";
  parameter units.Pressure p_par = 100*1000;
  parameter units.Temperature T_par = 288.15;
  parameter units.MassFlowRate m_flow_Min = 0.0001;
  parameter units.MassFlowRate m_flow_Max = 0.1;
  parameter Real arrowMin = 0.01;
  parameter Real arrowMax = 30;
  //--------------------
  //Modelica.Units.SI.MassFlowRate m_flow;
  VolumeVisState_RefArrAndKey01 Vol_pVis_1_1(nPorts = 3, redeclare package Medium = fluid1, varVector = combiTimeTable1.y, stringVector = combiTimeTable1.y_column, keyString_p = "vol_1_1.medium.p", pContourMin = pContourMin, pContourMax = pContourMax, switchVisContour = switchVisContour, keyString_T = "vol_1_1.medium.T", use_y_p = true, use_y_T = true) annotation(
    Placement(transformation(origin = {158, 81}, extent = {{-10, -10}, {10, 10}})));
  Utilities.CombiTimeTableAll00 combiTimeTable1(nColMax = 24, strFileName = "modelica://FluidSystemComponents/Visualizers/Examples/ex_FluidNW_ex01_v001_res.csv", timeEvents = Modelica.Blocks.Types.TimeEvents.NoTimeEvents) annotation(
    Placement(transformation(origin = {42, 18}, extent = {{-10, -10}, {10, 10}})));
  MassFlowDisp_RefArrAndKey00 visMflow_1_0_to_1_1(keyString = "rst_1_0_to_1_1.m_flow", redeclare package Medium = fluid1, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax) annotation(
    Placement(transformation(origin = {131.667, 76}, extent = {{-8.33333, -5}, {8.33333, 5}})));
  MassFlowDisp_RefArrAndKey00 visMflow_1_1_to_1_2(redeclare package Medium = fluid1, keyString = "rst_1_1_to_1_2.m_flow", stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax, use_y_m_flow = true) annotation(
    Placement(transformation(origin = {185, 75.6}, extent = {{-9, -5.4}, {9, 5.4}})));
  MassFlowDisp_RefArrAndKey00 VisMflow_1_2_to_1_3(redeclare package Medium = fluid1, keyString = "rst_1_2_to_1_3.m_flow", stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax) annotation(
    Placement(transformation(origin = {237, 75.6}, extent = {{-9, -5.4}, {9, 5.4}})));
  MassFlowDisp_RefArrAndKey00 VisMflow_1_3_to_1_4(redeclare package Medium = fluid1, keyString = "rst_1_3_to_1_4.m_flow", stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax) annotation(
    Placement(transformation(origin = {289, 75.6}, extent = {{-9, -5.4}, {9, 5.4}})));
  MassFlowDisp_RefArrAndKey00 VisMflow_0_1_to_1_1(redeclare package Medium = fluid1, keyString = "rst_0_1_to_1_1.m_flow", stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax) annotation(
    Placement(transformation(origin = {157.667, 108}, extent = {{-8.33333, -5}, {8.33333, 5}}, rotation = -90)));
  MassFlowDisp_RefArrAndKey00 VisMflow_0_2_to_1_2(redeclare package Medium = fluid1, keyString = "rst_0_2_to_1_2.m_flow", stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax) annotation(
    Placement(transformation(origin = {211.667, 108}, extent = {{-8.33333, -5}, {8.33333, 5}}, rotation = -90)));
  MassFlowDisp_RefArrAndKey00 VisMflow_0_3_to_1_3(redeclare package Medium = fluid1, keyString = "rst_0_3_to_1_3.m_flow", stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = arrowMin, thickArrowMax = arrowMax) annotation(
    Placement(transformation(origin = {263.667, 108}, extent = {{-8.33333, -5}, {8.33333, 5}}, rotation = -90)));
  Modelica.Blocks.Interaction.Show.RealValue dispTime(significantDigits = 3) annotation(
    Placement(transformation(origin = {41, 60}, extent = {{-9, -6}, {9, 6}})));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_1_2(redeclare package Medium = fluid1, keyString_p = "vol_1_2.medium.p", nPorts = 4, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "vol_1_2.medium.T", use_y_p = true, use_y_T = true) annotation(
    Placement(transformation(origin = {212, 81}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_1_3(redeclare package Medium = fluid1, keyString_p = "vol_1_3.medium.p", nPorts = 3, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "vol_1_3.medium.T") annotation(
    Placement(transformation(origin = {264, 81}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_1_0(redeclare package Medium = fluid1, keyString_p = "boundary_1_0.medium.p", nPorts = 1, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "boundary_1_0.medium.T") annotation(
    Placement(transformation(origin = {104, 76}, extent = {{-10, -10}, {10, 10}}, rotation = 90)));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_1_4(redeclare package Medium = fluid1, keyString_p = "boundary_1_4.medium.p", nPorts = 1, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "boundary_1_4.medium.T") annotation(
    Placement(transformation(origin = {320, 76}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_0_1(redeclare package Medium = fluid1, keyString_p = "boundary_0_1.medium.p", nPorts = 1, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "boundary_0_1.medium.T") annotation(
    Placement(transformation(origin = {158, 140}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_0_2(redeclare package Medium = fluid1, keyString_p = "boundary_0_2.medium.p", nPorts = 1, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "boundary_0_2.medium.T") annotation(
    Placement(transformation(origin = {212, 140}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_0_3(redeclare package Medium = fluid1, keyString_p = "boundary_0_3.medium.p", nPorts = 1, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, switchVisContour = switchVisContour, keyString_T = "boundary_0_3.medium.T") annotation(
    Placement(transformation(origin = {264, 140}, extent = {{-10, -10}, {10, 10}})));
  ShowStateRefArrAndKey Vol_Vis_No2_1_1(stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, tytleString = "vol_1_1", keyString_p = "vol_1_1.medium.p", keyString_T = "vol_1_1.medium.T") annotation(
    Placement(transformation(origin = {162, 56.4}, extent = {{-8, -3.6}, {8, 3.6}})));
  ShowFlowRefArrAndKey visMflow_No2_1_1_to_1_2(stringVector = combiTimeTable1.y_column, varVector = combiTimeTable1.y, tytleString = "rst_1_1_to_1_2", keyString_m_flow = "rst_1_1_to_1_2.m_flow") annotation(
    Placement(transformation(origin = {189, 57.6667}, extent = {{-9, -2.33333}, {9, 2.33333}})));
  ShowRelDIff ShowRelDiff(use_u_value = true, use_u_valueBase = false, valueBase = Vol_pVis_1_2.y_p) annotation(
    Placement(transformation(origin = {176, 48}, extent = {{-5, -3}, {5, 3}})));
  ShowDIff ShowDiff(value = Vol_pVis_1_1.y_p, valueBase = Vol_pVis_1_2.y_p)  annotation(
    Placement(transformation(origin = {176, 42}, extent = {{-5, -3}, {5, 3}})));
  Sensor.TemperatureDispColor00 T_vol_1_2(redeclare package Medium = fluid1, TcontourMin = TcontourMin, TcontourMax = TcontourMax)  annotation(
    Placement(transformation(origin = {226, 54}, extent = {{-10, -4}, {10, 4}})));
equation
  dispTime.numberPort = time;
  connect(visMflow_1_0_to_1_1.port_b, Vol_pVis_1_1.ports[1]) annotation(
    Line(points = {{140, 76}, {158, 76}}, color = {0, 127, 255}));
  connect(visMflow_1_1_to_1_2.port_a, Vol_pVis_1_1.ports[2]) annotation(
    Line(points = {{176, 75.6}, {167, 75.6}, {167, 76}, {158, 76}}, color = {0, 127, 255}));
  connect(VisMflow_0_1_to_1_1.port_b, Vol_pVis_1_1.ports[3]) annotation(
    Line(points = {{157.667, 99.6667}, {157.667, 88.0001}, {158, 88.0001}, {158, 76}}, color = {0, 127, 255}));
  connect(visMflow_1_1_to_1_2.port_b, Vol_pVis_1_2.ports[1]) annotation(
    Line(points = {{194, 75.6}, {212, 75.6}}, color = {0, 127, 255}));
  connect(VisMflow_1_2_to_1_3.port_a, Vol_pVis_1_2.ports[2]) annotation(
    Line(points = {{228, 75.6}, {218, 75.6}, {218, 75.2}, {212, 75.2}}, color = {0, 127, 255}));
  connect(VisMflow_0_2_to_1_2.port_b, Vol_pVis_1_2.ports[3]) annotation(
    Line(points = {{211.667, 99.6667}, {211.667, 88.0001}, {211.001, 88.0001}, {211.001, 75.0001}}, color = {0, 127, 255}));
  connect(VisMflow_1_2_to_1_3.port_b, Vol_pVis_1_3.ports[1]) annotation(
    Line(points = {{246, 75.6}, {252, 75.6}, {252, 76}, {264, 76}}, color = {0, 127, 255}));
  connect(VisMflow_1_3_to_1_4.port_a, Vol_pVis_1_3.ports[2]) annotation(
    Line(points = {{280, 75.6}, {270, 75.6}, {270, 75.2}, {264, 75.2}}, color = {0, 127, 255}));
  connect(VisMflow_0_3_to_1_3.port_b, Vol_pVis_1_3.ports[3]) annotation(
    Line(points = {{263.667, 99.6667}, {263.667, 88.0001}, {263.001, 88.0001}, {263.001, 75.0001}}, color = {0, 127, 255}));
  connect(visMflow_1_0_to_1_1.port_a, Vol_pVis_1_0.ports[1]) annotation(
    Line(points = {{123.333, 76}, {109.333, 76}}, color = {0, 127, 255}));
  connect(Vol_pVis_1_4.ports[1], VisMflow_1_3_to_1_4.port_b) annotation(
    Line(points = {{315.1, 76}, {297.2, 76}}, color = {0, 127, 255}));
  connect(Vol_pVis_0_1.ports[1], VisMflow_0_1_to_1_1.port_a) annotation(
    Line(points = {{158, 135.1}, {158, 116.1}}, color = {0, 127, 255}));
  connect(Vol_pVis_0_2.ports[1], VisMflow_0_2_to_1_2.port_a) annotation(
    Line(points = {{212, 135.1}, {212, 116.1}}, color = {0, 127, 255}));
  connect(Vol_pVis_0_3.ports[1], VisMflow_0_3_to_1_3.port_a) annotation(
    Line(points = {{264, 135.1}, {264, 116.1}}, color = {0, 127, 255}));
  connect(Vol_pVis_1_1.y_p, ShowRelDiff.u_value) annotation(
    Line(points = {{168, 74}, {172, 74}, {172, 51.5}}, color = {0, 0, 127}, pattern = LinePattern.Dash));
  connect(T_vol_1_2.port, Vol_pVis_1_2.ports[4]) annotation(
    Line(points = {{216, 54}, {212, 54}, {212, 76}}, color = {0, 127, 255}));
  annotation(
    experiment(StartTime = 0, StopTime = 100, Tolerance = 1e-06, Interval = 0.1),
    Diagram(graphics = {Text(origin = {30, 67}, extent = {{-8, 3}, {8, -3}}, textString = "time="), Text(origin = {54, 60}, extent = {{-3, 3}, {3, -3}}, textString = "[s]"), Text(origin = {41, 40}, extent = {{-31, 5}, {31, -5}}, textString = "Component 
to read CSV time data", horizontalAlignment = TextAlignment.Left)}, coordinateSystem(extent = {{0, 0}, {360, 180}})));
end FluidNW_ex01_VisState_ex01;