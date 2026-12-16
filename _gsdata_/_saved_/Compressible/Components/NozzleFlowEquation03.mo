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
  parameter units.Area AmechTot_par = Modelica.Constants.pi / 4 * 0.05^2.0 "";
  parameter Real Cd_par = 0.8 "";
  
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  units.Pressure pVis_a;
  units.Pressure pVis_b;
  
  /* ******************************************************************************** */
equation
  AmechTot = AmechTot_par;
  Cd = Cd_par;
  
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
    Icon(graphics = {Text(origin = {0, -92}, extent = {{-200, 8}, {200, -8}}, textString = "%AmechTot_par")}));
    
    
end NozzleFlowEquation03;
