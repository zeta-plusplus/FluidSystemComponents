within FluidSystemComponents.Visualizers.Examples;

model VolumeVisState_RefArrAndKey00_ex01
  extends Modelica.Icons.Example;
  //--------------------
  import units=Modelica.Units.SI;
  //--------------------
  package fluid1 = Modelica.Media.Air.DryAirNasa;
  //--------------------
  parameter Modelica.Units.SI.Pressure pContourMin = 100*1000 "";
  parameter Modelica.Units.SI.Pressure pContourMax = 1000*1000 "";
  //--------------------
  FluidSystemComponents.Utilities.CombiTimeTableAll00 combiTimeTable1(nColMax = 24, strFileName = "modelica://FluidSystemComponents/Visualizers/Examples/ex_FluidNW_ex01_v001_res.csv", timeEvents = Modelica.Blocks.Types.TimeEvents.NoTimeEvents) annotation(
    Placement(transformation(origin = {40, 20}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interaction.Show.RealValue dispTime(significantDigits = 3) annotation(
    Placement(transformation(origin = {39, 62}, extent = {{-9, -6}, {9, 6}})));
  FluidSystemComponents.Visualizers.VolumeVisState_RefArrAndKey01 Vol_pVis_1_1(redeclare package Medium = fluid1, keyString_p = "vol_1_1.medium.p", nPorts = 3, pContourMax = pContourMax, pContourMin = pContourMin, stringVector = combiTimeTable1.y_column, switchVisContour = FluidSystemComponents.Visualizers.Types.SwitchVisState.p, varVector = combiTimeTable1.y, keyString_T = "vol_1_1.medium.T") annotation(
    Placement(transformation(origin = {106, 110}, extent = {{-10, -10}, {10, 10}})));
equation
  dispTime.numberPort = time;
  annotation(
    experiment(StartTime = 0, StopTime = 100, Tolerance = 1e-06, Interval = 0.05),
    Diagram(coordinateSystem(extent = {{0, 0}, {200, 200}}), graphics = {Text(origin = {28, 69}, extent = {{-8, 3}, {8, -3}}, textString = "time="), Text(origin = {52, 62}, extent = {{-3, 3}, {3, -3}}, textString = "[s]"), Text(origin = {39, 42}, extent = {{-31, 5}, {31, -5}}, textString = "Component 
to read CSV time data", horizontalAlignment = TextAlignment.Left)}));
end VolumeVisState_RefArrAndKey00_ex01;