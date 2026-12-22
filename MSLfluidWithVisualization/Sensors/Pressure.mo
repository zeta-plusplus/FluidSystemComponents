within FluidSystemComponents.MSLfluidWithVisualization.Sensors;

model Pressure
  extends FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.Volume_Vis_Base;
  extends Modelica.Fluid.Sensors.Pressure;
  
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  
  //----------------------------------------
  // variables
  //----------------------------------------
  units.Pressure pVis;
  
  
  
  //************************************************************  

equation
//-------------------------
  if (switchUnitP == Visualizers.Types.SwitchUnitVisPressure.kPa) then
    pVis = p/1000.0;
  else
    pVis = p;
  end if;
//-------------------------
//----------
  vecRGB = Colors.scalarToColor(p, pContourMin, pContourMax, colorMap);
  

  annotation(
    defaultComponentName = "pressure",
    Icon(coordinateSystem(preserveAspectRatio = false),
      graphics = {
        Text(origin = {-70, -230}, extent = {{-50, 30}, {50, -30}}, textString = "p", horizontalAlignment = TextAlignment.Right),
        
        Text(origin = {110, -230}, extent = {{-90, 30}, {90, -30}}, textString=DynamicSelect("0.0", String(pVis, significantDigits=sigDigits_p)), horizontalAlignment = TextAlignment.Left)
        
      }
    ));



end Pressure;