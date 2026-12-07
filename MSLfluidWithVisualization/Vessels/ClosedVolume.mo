within FluidSystemComponents.MSLfluidWithVisualization.Vessels;

model ClosedVolume
  extends FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.Volume_Vis_Base;
  extends Modelica.Fluid.Vessels.ClosedVolume;
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  
  //----------------------------------------
  // variables
  //----------------------------------------
  units.Pressure pVis;
equation
//----------
  if (switchUnitP == Visualizers.Types.SwitchUnitVisPressure.kPa) then
    pVis = medium.p/1000.0;
  else
    pVis = medium.p;
  end if;
//----------
  vecRGB = Colors.scalarToColor(medium.p, pContourMin, pContourMax, colorMap);
  
  
  annotation(
    defaultComponentName = "volume",
    Icon(coordinateSystem(preserveAspectRatio = false)));
    
end ClosedVolume;
