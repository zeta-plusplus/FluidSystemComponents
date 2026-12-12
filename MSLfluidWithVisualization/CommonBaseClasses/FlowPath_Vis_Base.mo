within FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses;

model FlowPath_Vis_Base
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  //----------------------------------------
  // parameter
  //----------------------------------------
  parameter Real colorMap[:, 3] = Colors.ColorMaps.jet() annotation(
    HideResult = true,
    Dialog(tab = "Visualization", group = "Icon"));
  //-----
  parameter Visualizers.Types.SwitchUnitVisPressure switchUnitP = Visualizers.Types.SwitchUnitVisPressure.kPa annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Integer sigDigits_p(min = 1) = 6 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Modelica.Units.SI.Pressure pContourMin = 100000 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Modelica.Units.SI.Pressure pContourMax = 500000 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  //-----
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature switchUnitT = FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature.K annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Integer sigDigits_T(min = 1) = 6 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Modelica.Units.SI.Temperature TcontourMin = 273.15 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Modelica.Units.SI.Temperature TcontourMax = 373.15 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  //-----
  parameter Integer significantDigits_m_flow(min = 1) = 4 "Number of significant digits to be shown" annotation(
    Dialog(tab = "Visualization", group = "mass flow"));
  parameter units.MassFlowRate m_flow_Min = 0.01 annotation(
    Dialog(tab = "Visualization", group = "mass flow"));
  parameter units.MassFlowRate m_flow_Max = 10 annotation(
    Dialog(tab = "Visualization", group = "mass flow"));
  parameter Real thickArrowMin = 0.001 annotation(
    Dialog(tab = "Visualization", group = "mass flow"));
  parameter Real thickArrowMax = 40 annotation(
    Dialog(tab = "Visualization", group = "mass flow"));
  //----------------------------------------
  // constants
  //----------------------------------------
  constant Integer nMid = 2;
  //----------------------------------------
  // variables
  //----------------------------------------
  Real vecRGB_a[3];
  Real vecRGB_b[3];
  Real vecRGB_mid[nMid, 3];
  units.Pressure pVis_a;
  units.Pressure pVis_b;
  units.Pressure pVis_mid[nMid];
  units.Pressure delta_p;
  //-----
  String unitStr_m_flow;
  String unitStr_p;
  String unitStr_T;
  //-----
  units.MassFlowRate m_flow_vis;
  Real thickArrowFwd;
  Real thickArrowBwd;
  Real sizeArrowFwd;
  Real sizeArrowBwd;
equation

//----------
  if (switchUnitP == Visualizers.Types.SwitchUnitVisPressure.kPa) then
    unitStr_p="kPa";
  else
    unitStr_p="Pa";
  end if;
//----------
 if (switchUnitT == Visualizers.Types.SwitchUnitVisTemperature.K) then
    unitStr_T="K";
  else
    unitStr_T="K";
  end if;
//----------
  unitStr_m_flow="kg/s";
//----------
  
  
  annotation(
    Icon(coordinateSystem(extent = {{-120, -100}, {120, 100}},preserveAspectRatio = false), 
    graphics = {
    
    
    Rectangle(origin = {-90, -7}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB_a[1], vecRGB_a[2], vecRGB_a[3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-30, 107}, {30, -94}}), 
    Rectangle(origin = {-30, -7}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB_mid[1, 1], vecRGB_mid[1, 2], vecRGB_mid[1, 3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-30, 107}, {30, -94}}), 
    Rectangle(origin = {30, -8}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB_mid[2, 1], vecRGB_mid[2, 2], vecRGB_mid[2, 3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-30, 108}, {30, -93}}), 
    Rectangle(origin = {90, -8}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB_b[1], vecRGB_b[2], vecRGB_b[3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-30, 108}, {30, -93}}), 
    
    
    
    Line(origin = {-0.2, -1.33}, points = {{-100, 0}, {90, 0}}, thickness = DynamicSelect(3, thickArrowFwd), arrow = {Arrow.None, Arrow.Open}, arrowSize = DynamicSelect(14, sizeArrowFwd)), 
    Line(origin = {-180.17, -0.73}, points = {{270, 0}, {90, 0}}, pattern = LinePattern.Dash, thickness = DynamicSelect(0.25, thickArrowBwd), arrow = {Arrow.None, Arrow.Open}, arrowSize = DynamicSelect(0, sizeArrowBwd))
    
    }),
    Diagram(graphics));


end FlowPath_Vis_Base;