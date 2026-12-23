within FluidSystemComponents.MSLfluidWithVisualization.Sensors;

model MassFlowRate
  extends Modelica.Fluid.Sensors.MassFlowRate;
  extends FluidSystemComponents.MSLfluidWithVisualization.CommonBaseClasses.FlowPath_FlowVis_Base;
  
  
  
  
equation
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
    defaultComponentName = "m_flow",
    Icon(
      graphics = {
        
        Text(origin = {-44, 102}, extent = {{-44, 14}, {44, -14}}, textString=DynamicSelect("0.0", String(m_flow_vis, significantDigits=sigDigits_m_flow)),  horizontalAlignment = TextAlignment.Left)
      
      }));
    
  
  
  
end MassFlowRate;