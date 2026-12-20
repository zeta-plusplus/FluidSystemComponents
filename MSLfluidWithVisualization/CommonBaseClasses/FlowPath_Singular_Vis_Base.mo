within FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses;

model FlowPath_Singular_Vis_Base
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  //----------------------------------------
  // parameter
  //----------------------------------------
  replaceable parameter FluidSystemComponents.Visualizers.Types.SwitchVisState switchVisContour= FluidSystemComponents.Visualizers.Types.SwitchVisState.p annotation(
    HideResult = true,
    Dialog(tab = "Visualization", group = "Icon", choicesAllMatching=false));
  
  parameter Boolean use_y_m_flow=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  
  parameter Real colorMap[:, 3] = Colors.ColorMaps.jet() annotation(
    HideResult = true,
    Dialog(tab = "Visualization", group = "Icon"));
  //-----
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisPressure switchUnitP = FluidSystemComponents.Visualizers.Types.SwitchUnitVisPressure.kPa annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Integer sigDigits_p(min = 1) = 4 "" annotation(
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
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisMassFlow switchUnitMflow = FluidSystemComponents.Visualizers.Types.SwitchUnitVisMassFlow.kg_per_s annotation(
    Dialog(tab = "Visualization", group = "mass flow"));
  parameter Integer sigDigits_m_flow(min = 1) = 4 "Number of significant digits to be shown" annotation(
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
  //----------------------------------------
  // variables
  //----------------------------------------
  Real vecRGB_a[3];
  Real vecRGB_b[3];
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
  
  
  //----------------------------------------
  // Interface
  //----------------------------------------
  Modelica.Blocks.Interfaces.RealOutput y_m_flow if use_y_m_flow  annotation(
    Placement(transformation(origin = {110, -100}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {150, -100}, extent = {{-10, -10}, {10, 10}})));
  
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
    Icon(coordinateSystem(extent = {{-140, -100}, {140, 100}}, preserveAspectRatio = false), 
    graphics = {
    
    
    Rectangle(origin = {-70, -7}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB_a[1], vecRGB_a[2], vecRGB_a[3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-70, 107}, {70, -94}}), 
    Rectangle(origin = {70, -8}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB_b[1], vecRGB_b[2], vecRGB_b[3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-70, 108}, {70, -93}}), 
    
    
    
    Line(origin = {-0.2, -1.33}, points = {{-100, 0}, {90, 0}}, thickness = DynamicSelect(3, thickArrowFwd), arrow = {Arrow.None, Arrow.Open}, arrowSize = DynamicSelect(14, sizeArrowFwd)), 
    Line(origin = {-180.17, -0.73}, points = {{270, 0}, {90, 0}}, pattern = LinePattern.Dash, thickness = DynamicSelect(0.25, thickArrowBwd), arrow = {Arrow.None, Arrow.Open}, arrowSize = DynamicSelect(0, sizeArrowBwd))
    
    }),
    Diagram(graphics));
end FlowPath_Singular_Vis_Base;