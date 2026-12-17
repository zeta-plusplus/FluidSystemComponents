within FluidSystemComponents.Visualizers;

model VolumeVisState_RefArrAndKey01
  extends . FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.Volume_Vis_Base;
  
  //----------------------------------------
  // Import
  //----------------------------------------
  import units = Modelica.Units.SI;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  //----------------------------------------
  // replaceable
  //----------------------------------------
  replaceable package Medium = Modelica.Media.Interfaces.PartialMedium "Medium in the component" annotation(
    choicesAllMatching = true);
  replaceable String stringVector[:] "";
  replaceable Real varVector[:] "";
  //----------------------------------------
  // parameter
  //----------------------------------------
  //parameter FluidSystemComponents.Visualizers.Types.SwitchVisState switchVisContour;
  parameter String keyString_p = "keyString_p";
  parameter String keyString_T = "keyString_T";
  parameter Boolean use_HeatTransfer = false "= true to use the HeatTransfer model" annotation(
    Dialog(tab = "Assumptions", group = "Heat transfer"));
  parameter Integer nPorts = 0 "Number of ports" annotation(
    Evaluate = true,
    Dialog(connectorSizing = true, tab = "General", group = "Ports"));
  parameter units.Volume fluidVolume = 0.001 "no effect on component functionality";
  //----------------------------------------
  // variables
  //----------------------------------------
  Integer indexP;
  Integer indexT;
  Medium.BaseProperties medium;
  Medium.EnthalpyFlowRate ports_H_flow[nPorts];
  units.EnergyFlowRate[nPorts] ports_E_flow "Flow of kinetic and potential energy at device boundary";
  units.MassFlowRate mb_flow "Mass flows across boundaries";
  units.EnthalpyFlowRate Hb_flow "Enthalpy flow across boundaries or energy source/sink";
  units.HeatFlowRate Qb_flow "Heat flow across boundaries or energy source/sink";
  units.Pressure pVis(start=1e5);
  units.Temperature Tvis(start=288.15);
  //----------------------------------------
  // interface
  //----------------------------------------
  Modelica.Fluid.Vessels.BaseClasses.VesselFluidPorts_b ports[nPorts](redeclare each package Medium = Medium) "Fluid inlets and outlets" annotation(
    Placement(transformation(origin = {0, -100}, extent = {{-40, -10}, {40, 10}}), iconTransformation(origin = {0, -98}, extent = {{-40, -10}, {40, 10}})));
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_a heatPort if use_HeatTransfer annotation(
    Placement(transformation(extent = {{-110, -10}, {-90, 10}})));
  //************************************************************
equation
//-------------------------
  indexP =Utilities.f_indexByName00(stringVector, keyString_p);
  indexT =Utilities.f_indexByName00(stringVector, keyString_T);
//-------------------------
  if(switchVisContour==FluidSystemComponents.Visualizers.Types.SwitchVisState.p)then
    vecRGB = Colors.scalarToColor(medium.p, pContourMin, pContourMax, colorMap);
  elseif(switchVisContour==FluidSystemComponents.Visualizers.Types.SwitchVisState.T)then
    vecRGB = Colors.scalarToColor(medium.T,TcontourMin, TcontourMax, colorMap);
  else
    vecRGB = Colors.scalarToColor(medium.p, pContourMin, pContourMax, colorMap);
  end if;
//-------------------------
  if (switchUnitP ==Visualizers.Types.SwitchUnitVisPressure.kPa) then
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
  medium.p = varVector[indexP];
  medium.T = varVector[indexT];
  mb_flow = sum(ports.m_flow);
  Hb_flow = sum(ports_H_flow) + sum(ports_E_flow);
  
  //-----
  if (use_HeatTransfer) then
    Qb_flow = heatPort.Q_flow;
  else
    Qb_flow = 0.0;
  end if;
  //-----
  if(use_y_p)then
    y_p= medium.p;
  end if;
  //-----
  if(use_y_T)then
    y_T= medium.T;
  end if;
  
  //----------
  for i in 1:nPorts loop
    ports_H_flow[i] = ports[i].m_flow*actualStream(ports[i].h_outflow) "Enthalpy flow";
    ports_E_flow[i] = 0.0 "Flow of kinetic and potential energy";
    ports[i].p = medium.p;
    ports[i].h_outflow = medium.h;
    ports[i].Xi_outflow = medium.Xi;
  end for;
  //-----
  
  
  annotation(
    defaultComponentName = "VisVolState",
    Icon(coordinateSystem(preserveAspectRatio = false), 
    graphics = {
    
    Ellipse(fillColor = {170, 213, 255}, fillPattern = FillPattern.Sphere, extent = {{-100, 100}, {100, -100}}), 
    
    Text(origin = {0, 180}, extent = {{-200, 20}, {200, -20}}, textString="%{keyString_p}"),
    Text(origin = {0, 140}, extent = {{-200, 20}, {200, -20}}, textString = "%{keyString_T}"),
    
    
    Text(origin = {-60, -230}, extent = {{-50, 30}, {50, -30}}, textString = "p=", horizontalAlignment = TextAlignment.Right),
    
    Text(origin = {105, -230}, extent = {{-95, 30}, {95, -30}}, textString=DynamicSelect("0.0", String(pVis, significantDigits=sigDigits_p)), horizontalAlignment = TextAlignment.Left),
    
    Text(origin = {-60, -290}, extent = {{-50, 30}, {50, -30}}, textString = "T=", horizontalAlignment = TextAlignment.Right),
    
    Text(origin = {105, -290}, extent = {{-95, 30}, {95, -30}}, textString=DynamicSelect("0.0", String(Tvis, significantDigits=sigDigits_T)), horizontalAlignment = TextAlignment.Left)
    
    }
    ),
    Diagram(graphics
    ));

end VolumeVisState_RefArrAndKey01;