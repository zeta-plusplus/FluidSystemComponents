within FluidSystemComponents.Compressible.Examples.Tutorial;

model FluidNW_ex01_v001
  extends Modelica.Icons.Example;
  //-------------------------
  import units = Modelica.Units.SI;
  //-------------------------
  parameter units.Volume volStd = 0.1;
  parameter Modelica.Units.SI.Pressure pContourMin = -50*1000 "";
  parameter Modelica.Units.SI.Pressure pContourMax = 1000*1000 "";
  parameter units.Temperature TcontourMin(displayUnit = "K") = 100 "";
  parameter units.Temperature TcontourMax(displayUnit = "K") = 800 "";
  parameter units.MassFlowRate m_flow_Min = 0.0001;
  parameter units.MassFlowRate m_flow_Max = 0.1;
  parameter Real thickArrowMin = 0.01;
  parameter Real thickArrowMax = 30;
  //-------------------------
  package fluid1 = Modelica.Media.Air.DryAirNasa;
  //redeclare package Medium= fluid1,
  //-------------------------
  inner Modelica.Fluid.System system(T_ambient(displayUnit = "K") = 288.15, T_start(displayUnit = "K") = 288.15, energyDynamics = Modelica.Fluid.Types.Dynamics.DynamicFreeInitial, m_flow_start = 0, massDynamics = Modelica.Fluid.Types.Dynamics.FixedInitial, p_ambient = 100*1000, p_start = 100*1000) annotation(
    Placement(transformation(origin = {28, 26}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Ramp ramp_p0(duration = 10, height = 700*1000, offset = 100*1000, startTime = 25) annotation(
    Placement(transformation(origin = {154, 274}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Fluid.Sources.Boundary_pT boundary_0_1(redeclare package Medium = fluid1, T(displayUnit = "K") = 600, nPorts = 1, p = 100*1000, use_p_in = true) annotation(
    Placement(transformation(origin = {174, 214}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder_p0(T = 0.5, initType = Modelica.Blocks.Types.Init.SteadyState) annotation(
    Placement(transformation(origin = {154, 244}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_0_1_to_1_1(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.01^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax, use_u_AmechTot = true) annotation(
    Placement(transformation(origin = {183.974, 168.413}, extent = {{-20.587, -10.9737}, {20.587, 10.9737}}, rotation = -90)));
  Modelica.Fluid.Vessels.ClosedVolume vol_1_2(redeclare package Medium = fluid1, V = volStd, nPorts = 4, use_portsData = false) annotation(
    Placement(transformation(origin = {334, 120}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Fluid.Vessels.ClosedVolume vol_1_1(redeclare package Medium = fluid1, V = volStd, nPorts = 3, use_portsData = false) annotation(
    Placement(transformation(origin = {184, 120}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_0_2_to_1_2(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.02^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax) annotation(
    Placement(transformation(origin = {334, 170}, extent = {{-20, -11}, {20, 11}}, rotation = -90)));
  Modelica.Blocks.Continuous.FirstOrder firstOrder_p1(T = 0.5, initType = Modelica.Blocks.Types.Init.SteadyState) annotation(
    Placement(transformation(origin = {304, 244}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_p1(duration = 10, height = 200*1000, offset = 100*1000, startTime = 20) annotation(
    Placement(transformation(origin = {304, 274}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Fluid.Sources.Boundary_pT boundary_0_2(redeclare package Medium = fluid1, T(displayUnit = "K") = 200, nPorts = 1, p = 100*1000, use_p_in = true) annotation(
    Placement(transformation(origin = {324, 214}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_1_1_to_1_2(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.02^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax) annotation(
    Placement(transformation(origin = {269, 124}, extent = {{-20, -11}, {20, 11}})));
  Modelica.Fluid.Vessels.ClosedVolume vol_1_3(redeclare package Medium = fluid1, V = volStd, nPorts = 4, use_portsData = false) annotation(
    Placement(transformation(origin = {444, 120}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_0_3_to_1_3(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.005^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax) annotation(
    Placement(transformation(origin = {444, 170}, extent = {{-20, -11}, {20, 11}}, rotation = -90)));
  Modelica.Fluid.Sources.Boundary_pT boundary_0_3(redeclare package Medium = fluid1, T(displayUnit = "K") = 400, nPorts = 1, p = 100*1000, use_p_in = true) annotation(
    Placement(transformation(origin = {434, 214}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder_p2(T = 0.5, initType = Modelica.Blocks.Types.Init.SteadyState) annotation(
    Placement(transformation(origin = {414, 244}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_p2(duration = 10, height = -50*1000, offset = 100*1000, startTime = 15) annotation(
    Placement(transformation(origin = {414, 274}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_1_2_to_1_3(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.015^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax) annotation(
    Placement(transformation(origin = {390, 124}, extent = {{-20, -11}, {20, 11}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder_p1000(T = 0.5, initType = Modelica.Blocks.Types.Init.SteadyState) annotation(
    Placement(transformation(origin = {74, 154}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_p1000(duration = 10, height = 1000*1000, offset = 100*1000, startTime = 5) annotation(
    Placement(transformation(origin = {74, 184}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Fluid.Sources.Boundary_pT boundary_1_0(redeclare package Medium = fluid1, T(displayUnit = "K") = 300, nPorts = 1, p = 100*1000, use_p_in = true) annotation(
    Placement(transformation(origin = {94, 124}, extent = {{-10, -10}, {10, 10}})));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_1_0_to_1_1(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.002^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax, use_y_m_flow = true, use_u_AmechTot = false) annotation(
    Placement(transformation(origin = {140, 124}, extent = {{-20, -11}, {20, 11}})));
  Modelica.Fluid.Sources.Boundary_pT boundary_1_4(redeclare package Medium = fluid1, T(displayUnit = "K") = 500, nPorts = 1, p = 100*1000, use_p_in = true) annotation(
    Placement(transformation(origin = {554, 124}, extent = {{10, -10}, {-10, 10}})));
  Modelica.Blocks.Continuous.FirstOrder firstOrder_p1001(T = 0.5, initType = Modelica.Blocks.Types.Init.SteadyState) annotation(
    Placement(transformation(origin = {574, 164}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Sources.Ramp ramp_p1001(duration = 10, height = 500*1000, offset = 100*1000, startTime = 20) annotation(
    Placement(transformation(origin = {574, 194}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  .FluidSystemComponents.Compressible.Components.NozzleFlowEquation03 rst_1_3_to_1_4(redeclare package Medium = fluid1, AmechTot_par = Modelica.Constants.pi/4*0.002^2, pContourMin = pContourMin, pContourMax = pContourMax, TcontourMin = TcontourMin, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax) annotation(
    Placement(transformation(origin = {502, 124}, extent = {{-20, -11}, {20, 11}})));
  Modelica.Blocks.Sources.Ramp ramp_rst_0_1_to_1_1(height = 0.9*Modelica.Constants.pi/4*0.01^2, duration = 10, offset = 0.1*Modelica.Constants.pi/4*0.01^2, startTime = 80)  annotation(
    Placement(transformation(origin = {212, 173}, extent = {{5, -5}, {-5, 5}})));
  MSLfluidWithVisualization.Sensors.TemperatureTwoPort temperature(redeclare package Medium = fluid1, TcontourMin = TcontourMin, TcontourMax = TcontourMax)  annotation(
    Placement(transformation(origin = {308, 124}, extent = {{-8, -8}, {8, 8}})));
  MSLfluidWithVisualization.Sensors.Pressure p_vol_1_2(pContourMin = pContourMin, pContourMax = pContourMax, redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {334, 95}, extent = {{-9,9}, {9, - 9}})));
  MSLfluidWithVisualization.Sensors.MassFlowRate m_flow_1_1_to_1_2(redeclare package Medium = fluid1, m_flow_Min = m_flow_Min, m_flow_Max = m_flow_Max, thickArrowMin = thickArrowMin, thickArrowMax = thickArrowMax)  annotation(
    Placement(transformation(origin = {229, 124}, extent = {{-9, -9}, {9, 9}})));
  MSLfluidWithVisualization.Sensors.Temperature T_1_3(TcontourMin = TcontourMin, TcontourMax = TcontourMax, redeclare package Medium = fluid1)  annotation(
    Placement(transformation(origin = {462, 100}, extent = {{-10, -10}, {10, 10}})));
equation
  connect(ramp_p0.y, firstOrder_p0.u) annotation(
    Line(points = {{154, 263}, {154, 255}}, color = {0, 0, 127}));
  connect(firstOrder_p0.y, boundary_0_1.p_in) annotation(
    Line(points = {{154, 233}, {154, 221}, {162, 221}}, color = {0, 0, 127}));
  connect(boundary_0_1.ports[1], rst_0_1_to_1_1.port_a) annotation(
    Line(points = {{184, 214}, {184, 183}}, color = {0, 127, 255}, thickness = 2));
  connect(firstOrder_p1.y, boundary_0_2.p_in) annotation(
    Line(points = {{304, 233}, {304, 221}, {312, 221}}, color = {0, 0, 127}));
  connect(ramp_p1.y, firstOrder_p1.u) annotation(
    Line(points = {{304, 263}, {304, 255}}, color = {0, 0, 127}));
  connect(rst_0_2_to_1_2.port_a, boundary_0_2.ports[1]) annotation(
    Line(points = {{334, 184.286}, {334, 211.429}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_0_3_to_1_3.port_a, boundary_0_3.ports[1]) annotation(
    Line(points = {{444, 184.286}, {444, 211.429}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_1_2_to_1_3.port_a, vol_1_2.ports[1]) annotation(
    Line(points = {{375.714, 124}, {333.714, 124}, {333.714, 110}}, color = {0, 127, 255}, thickness = 2));
  connect(ramp_p2.y, firstOrder_p2.u) annotation(
    Line(points = {{414, 263}, {414, 255}}, color = {0, 0, 127}));
  connect(firstOrder_p2.y, boundary_0_3.p_in) annotation(
    Line(points = {{414, 233}, {414, 221}, {422, 221}}, color = {0, 0, 127}));
  connect(rst_1_0_to_1_1.port_a, boundary_1_0.ports[1]) annotation(
    Line(points = {{126, 124}, {103.857, 124}}, color = {0, 127, 255}, thickness = 2));
  connect(firstOrder_p1000.y, boundary_1_0.p_in) annotation(
    Line(points = {{74, 143}, {74, 131}, {82, 131}}, color = {0, 0, 127}));
  connect(ramp_p1000.y, firstOrder_p1000.u) annotation(
    Line(points = {{74, 173}, {74, 165}}, color = {0, 0, 127}));
  connect(ramp_p1001.y, firstOrder_p1001.u) annotation(
    Line(points = {{574, 183}, {574, 175}}, color = {0, 0, 127}));
  connect(boundary_1_4.p_in, firstOrder_p1001.y) annotation(
    Line(points = {{566, 132}, {574, 132}, {574, 154}}, color = {0, 0, 127}));
  connect(rst_1_0_to_1_1.port_b, vol_1_1.ports[1]) annotation(
    Line(points = {{154, 124}, {184, 124}, {184, 110}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_0_1_to_1_1.port_b, vol_1_1.ports[2]) annotation(
    Line(points = {{184, 154}, {184,  110}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_0_2_to_1_2.port_b, vol_1_2.ports[2]) annotation(
    Line(points = {{334, 155.714}, {334,   109.714}}, color = {0, 127, 255}, thickness = 2));
  connect(boundary_1_4.ports[1], rst_1_3_to_1_4.port_b) annotation(
    Line(points = {{544, 124}, {516, 124}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_1_2_to_1_3.port_b, vol_1_3.ports[1]) annotation(
    Line(points = {{404.286, 124}, {444.286, 124}, {444.286, 110}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_1_3_to_1_4.port_a, vol_1_3.ports[2]) annotation(
    Line(points = {{488, 124}, {443.714, 124}, {443.714, 110}}, color = {0, 127, 255}, thickness = 2));
  connect(rst_0_3_to_1_3.port_b, vol_1_3.ports[3]) annotation(
    Line(points = {{444, 155.714}, {444, 109.714}}, color = {0, 127, 255}, thickness = 2));
  connect(ramp_rst_0_1_to_1_1.y, rst_0_1_to_1_1.u_AmechTot) annotation(
    Line(points = {{206.5, 173}, {196, 173}}, color = {0, 0, 127}));
  connect(temperature.port_b, vol_1_2.ports[3]) annotation(
    Line(points = {{312, 124}, {334, 124}, {334, 110}}, color = {0, 127, 255}, thickness = 2));
  connect(temperature.port_a, rst_1_1_to_1_2.port_b) annotation(
    Line(points = {{304, 124}, {283, 124}}, color = {0, 127, 255}, thickness = 2));
  connect(p_vol_1_2.port, vol_1_2.ports[4]) annotation(
    Line(points = {{334, 99.5}, {334, 110}}, color = {0, 127, 255}));
  connect(m_flow_1_1_to_1_2.port_b, rst_1_1_to_1_2.port_a) annotation(
    Line(points = {{238, 124}, {254, 124}}, color = {0, 127, 255}, thickness = 2));
  connect(vol_1_1.ports[3], m_flow_1_1_to_1_2.port_a) annotation(
    Line(points = {{184, 110}, {184, 124}, {220, 124}}, color = {0, 127, 255}, thickness = 2));
  connect(vol_1_3.ports[4], T_1_3.port) annotation(
    Line(points = {{444, 110}, {444, 95}, {462, 95}}, color = {0, 127, 255}));
  annotation(
    Diagram(coordinateSystem(extent = {{0, 0}, {600, 300}})),
    experiment(StartTime = 0, StopTime = 100, Tolerance = 1e-06, Interval = 0.01),
    Icon(coordinateSystem(extent = {{-300, -260}, {300, 260}})));
end FluidNW_ex01_v001;