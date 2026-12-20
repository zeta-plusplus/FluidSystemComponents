within FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses;

model Volume_Vis_Base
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
  //-----
  parameter Boolean use_y_p=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  parameter Boolean use_y_T=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  //-----
  parameter Real colorMap[:, 3] = Colors.ColorMaps.jet() annotation(
    HideResult = true,
    Dialog(tab = "Visualization", group = "Icon"));
  //----------
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisPressure switchUnitP = FluidSystemComponents.Visualizers.Types.SwitchUnitVisPressure.kPa annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Integer sigDigits_p(min = 1) = 4 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Modelica.Units.SI.Pressure pContourMin = 100000 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Modelica.Units.SI.Pressure pContourMax = 500000 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  //----------
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature switchUnitT = FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature.K annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Integer sigDigits_T(min = 1) = 5 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Modelica.Units.SI.Temperature TcontourMin = 273.15 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Modelica.Units.SI.Temperature TcontourMax = 373.15 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  String unitStr_p;
  String unitStr_T;
  Real vecRGB[3];
  
  //----------------------------------------
  // interface
  //----------------------------------------
  Modelica.Blocks.Interfaces.RealOutput y_p if use_y_p  annotation(
    Placement(transformation(origin = {110, -61}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {210, -140}, extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Interfaces.RealOutput y_T if use_y_T annotation(
    Placement(transformation(origin = {110, -80}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {210, -180}, extent = {{-10, -10}, {10, 10}})));
  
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
  
  
  annotation(
    Diagram(graphics),
    Icon(graphics = {
    
    Rectangle(origin = {0, -14}, fillColor = DynamicSelect({245, 245, 245}, {vecRGB[1], vecRGB[2], vecRGB[3]}), pattern = LinePattern.Dot, fillPattern = FillPattern.Solid, extent = {{-200, 215}, {200, -186}}) 
    
    }, coordinateSystem(extent = {{-200, -200}, {200, 200}},preserveAspectRatio = false)));



end Volume_Vis_Base;