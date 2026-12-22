within FluidSystemComponents.MSLfluidWithVisualization.Sensors;

model TemperatureTwoPort
  extends FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.Volume_Vis_Base;
  extends Modelica.Fluid.Sensors.TemperatureTwoPort;
  
  
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  units.Temperature Tvis;
  
  
  
  //************************************************************  
equation
//-------------------------
  if (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.K) then
    Tvis = T;
  elseif (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.degC) then
    Tvis = T-273.15;
  else
    Tvis = T;
  end if;
//-------------------------
//----------
  vecRGB = Colors.scalarToColor(T, TcontourMin, TcontourMax, colorMap);



  annotation(
    defaultComponentName = "temperature",
    Icon(coordinateSystem(preserveAspectRatio = false),
      graphics = {
        
        Text(origin = {-70, -230}, extent = {{-50, 30}, {50, -30}}, textString = "T", horizontalAlignment = TextAlignment.Right),
        
        Text(origin = {110, -230}, extent = {{-90, 30}, {90, -30}}, textString=DynamicSelect("0.0", String(T, significantDigits=sigDigits_T)), horizontalAlignment = TextAlignment.Left)
        
      }
    ));





end TemperatureTwoPort;