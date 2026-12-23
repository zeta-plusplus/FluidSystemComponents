within FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses;

model FlowPath_FlowVis_Base
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  //----------------------------------------
  // parameter
  //----------------------------------------
  parameter Boolean use_y_m_flow=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  
  //-----
  parameter . FluidSystemComponents.Visualizers.Types.SwitchUnitVisMassFlow switchUnitMflow =Visualizers.Types.SwitchUnitVisMassFlow.kg_per_s annotation(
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
  //-----
  String unitStr_m_flow;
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
  unitStr_m_flow="kg/s";
//----------

  
  
  annotation(
    Icon(coordinateSystem(extent = {{-140, -100}, {140, 100}}, preserveAspectRatio = false), 
    graphics = {
    
    
    
    
    Line(origin = {-0.2, -1.33}, points = {{-100, 0}, {90, 0}}, thickness = DynamicSelect(3, thickArrowFwd), arrow = {Arrow.None, Arrow.Open}, arrowSize = DynamicSelect(14, sizeArrowFwd)), 
    Line(origin = {-180.17, -0.73}, points = {{270, 0}, {90, 0}}, pattern = LinePattern.Dash, thickness = DynamicSelect(0.25, thickArrowBwd), arrow = {Arrow.None, Arrow.Open}, arrowSize = DynamicSelect(0, sizeArrowBwd))
    
    }),
    Diagram(graphics));



end FlowPath_FlowVis_Base;