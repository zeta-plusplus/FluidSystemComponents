within FluidSystemComponents.Compressible.Components;

model NozzleFlowEquation03
  extends FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.FlowPath_Singular_Vis_Base;
  extends FluidSystemComponents.Compressible.BaseClasses.NozzleFlowEquation_base03;
  
  //*****************************************************************
  import units = Modelica.Units.SI;
  import consts = Modelica.Constants;
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  
  /*-----------------------------------
      parameters
      -----------------------------------*/
  parameter Boolean use_u_AmechTot=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  
  //-----
  parameter units.Area AmechTot_par = Modelica.Constants.pi / 4 * 0.05^2.0 "";
  parameter Real Cd_par = 0.8 "";
  
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  units.Pressure pVis_a;
  units.Pressure pVis_b;
  
  //----------------------------------------
  // interfaces
  //----------------------------------------
  Modelica.Blocks.Interfaces.RealInput u_AmechTot if use_u_AmechTot annotation(
    Placement(transformation(origin = {-60, 120}, extent = {{-20, -20}, {20, 20}}, rotation = -90), iconTransformation(origin = {-30, 110}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  
  /* ******************************************************************************** */
equation
  if(use_u_AmechTot==true)then
    AmechTot = u_AmechTot;
  else
    AmechTot = AmechTot_par;
  end if;
  
  //-----
  Cd = Cd_par;
  
  //-----
  if(Modelica.Constants.small<=AmechTot_par*Cd_par)then
    flagClosed=false;
  else
    flagClosed=true;
  end if;
  
  //----------
  if (switchUnitP == Visualizers.Types.SwitchUnitVisPressure.kPa) then
    pVis_a = port_a.p/1000.0;
    pVis_b = port_b.p/1000.0;
  else
    pVis_a = port_a.p;
    pVis_b = port_b.p;
  end if;
  //----------
  vecRGB_a = Colors.scalarToColor(port_a.p, pContourMin, pContourMax, colorMap);
  vecRGB_b = Colors.scalarToColor(port_b.p, pContourMin, pContourMax, colorMap);
  
  //---------------------------------------------
  m_flow_vis=m_flow;
  //---------------
  if(0<=m_flow_vis)then
    thickArrowFwd= max(thickArrowMin, min(thickArrowMax, thickArrowMin + m_flow_vis* (thickArrowMax-thickArrowMin)/(m_flow_Max-m_flow_Min) ));
    sizeArrowFwd= 3.5*thickArrowFwd;
    thickArrowBwd= 0.0;
    sizeArrowBwd= 0.0;
  else
    thickArrowBwd= max(thickArrowMin, min(thickArrowMax, thickArrowMin + abs(m_flow_vis)* (thickArrowMax-thickArrowMin)/(m_flow_Max-m_flow_Min) ));
    sizeArrowBwd= 3.5*thickArrowBwd;
    thickArrowFwd= 0.0;
    sizeArrowFwd= 0.0;
  end if;  
  
  //---------------------------------------------
  if(use_y_m_flow)then
    y_m_flow= m_flow;
  end if;
  
  //----------------------------------------------------------------------
  annotation(
    defaultComponentName = "Restriction",
    Icon(
      graphics = {
        Text(origin = {28, -87}, extent = {{-110, 11}, {110, -11}}, textString = "%AmechTot_par", horizontalAlignment = TextAlignment.Left),
        
        Line(visible = use_u_AmechTot, origin = {-2, 0},   points = {{-28, 100}, {-28, 58}, {32,  -56}}, color = {0, 0, 127}, thickness = 2, arrow = {Arrow.None, Arrow.Half}, arrowSize = 8),
        
        Text(origin = {-114, -87}, extent = {{-20, 13}, {20, -13}}, textString = "Amech", horizontalAlignment = TextAlignment.Left),
        
        Text(origin = {-55, 87}, extent = {{-45, 13}, {45, -13}}, textString = "m_flow", horizontalAlignment = TextAlignment.Right), 
        Text(origin = {75, 85}, extent = {{-65, 15}, {65, -15}}, textString=DynamicSelect("0.0", String(m_flow_vis, significantDigits=sigDigits_m_flow)),  horizontalAlignment = TextAlignment.Left)
      
      }));
    
    
end NozzleFlowEquation03;