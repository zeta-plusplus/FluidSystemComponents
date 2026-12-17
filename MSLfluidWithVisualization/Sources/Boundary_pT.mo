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
equation
//----------
  if (switchUnitP == Visualizers.Types.SwitchUnitVisPressure.kPa) then
    pVis = medium.p/1000.0;
  else
    pVis = medium.p;
  end if;
//----------
  vecRGB = Colors.scalarToColor(ports[1].p, pContourMin, pContourMax, colorMap);
  
  annotation(
    defaultComponentName = "boundary",
    Icon(coordinateSystem(preserveAspectRatio = false)));
  
end Boundary_pT;
