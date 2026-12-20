within FluidSystemComponents.MSLfluidWithVisualization.Sources;

model Boundary_pT
  extends FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.Volume_Vis_Base;
  extends Modelica.Fluid.Sources.Boundary_pT;
  
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  
  //----------------------------------------
  // variables
  //----------------------------------------
  units.Pressure pVis;
  units.Temperature Tvis;
  
  
  //************************************************************    
equation
//----------
  if (switchUnitP == Visualizers.Types.SwitchUnitVisPressure.kPa) then
    pVis = medium.p/1000.0;
  else
    pVis = medium.p;
  end if;
//-------------------------
  if (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.K) then
    Tvis = medium.T;
  elseif (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.degC) then
    Tvis = medium.T-273.15;
  else
    Tvis = medium.T;
  end if;
//-------------------------

//----------
  vecRGB = Colors.scalarToColor(ports[1].p, pContourMin, pContourMax, colorMap);
  
  
  annotation(
    defaultComponentName = "boundary",
    Icon(coordinateSystem(preserveAspectRatio = false),
      graphics = {
        Text(origin = {-70, -230}, extent = {{-50, 30}, {50, -30}}, textString = "p", horizontalAlignment = TextAlignment.Right),
        
        Text(origin = {110, -230}, extent = {{-90, 30}, {90, -30}}, textString=DynamicSelect("0.0", String(pVis, significantDigits=sigDigits_p)), horizontalAlignment = TextAlignment.Left),
        
        Text(origin = {-70, -290}, extent = {{-50, 30}, {50, -30}}, textString = "T", horizontalAlignment = TextAlignment.Right),
        
        Text(origin = {110, -290}, extent = {{-90, 30}, {90, -30}}, textString=DynamicSelect("0.0", String(Tvis, significantDigits=sigDigits_T)), horizontalAlignment = TextAlignment.Left)
        
      }    
    ));
  
  
end Boundary_pT;