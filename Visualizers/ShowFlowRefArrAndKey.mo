within FluidSystemComponents.Visualizers;

model ShowFlowRefArrAndKey
  //----------------------------------------
  // parameter
  //----------------------------------------
  replaceable String stringVector[:] "";
  replaceable Real varVector[:] "";
  
  parameter String tytleString = "tytleString";
  parameter String keyString_m_flow = "keyString_m_flow";
  
  //----------
  parameter . FluidSystemComponents.Visualizers.Types.SwitchUnitVisMassFlow switchUnit_m_flow =Visualizers.Types.SwitchUnitVisMassFlow.kg_per_s annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Integer sigDigits_m_flow(min = 1) = 4 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  Modelica.Units.SI.Pressure value_m_flow;
  Integer index_value_m_flow;
  
  Real m_flow_vis(start=1e5);
  
equation
  //-------------------------
  index_value_m_flow =Utilities.f_indexByName00(stringVector, keyString_m_flow);
  //-------------------------
  value_m_flow = varVector[index_value_m_flow];
  
  //-------------------------
  if (switchUnit_m_flow ==Visualizers.Types.SwitchUnitVisMassFlow.kg_per_s) then
    m_flow_vis=value_m_flow;
  else
    m_flow_vis=value_m_flow;
  end if;
//-------------------------

  annotation(
    defaultComponentName = "VisFlow",
    Diagram(graphics),
    Icon(graphics = {
      Rectangle(fillColor = {246, 245, 244}, pattern = LinePattern.None,  fillPattern = FillPattern.Solid, borderPattern = BorderPattern.Raised, extent = {{-120, 40}, {120, -40}}), 
      Text(origin = {0, 59}, extent = {{-120, 11}, {120, -11}}, textString = "%{tytleString}"),
      
      Text(origin = {0, -58}, extent = {{-120, 10}, {120, -10}}, textString = "%{keyString_m_flow}"), 
      
      Text(origin = {-70, 1}, extent = {{-50, 26}, {50, -26}}, textString = "m_flow=", horizontalAlignment = TextAlignment.Right),
    
      Text(origin = {54, 0}, extent = {{-66, 25}, {66, -25}}, textString=DynamicSelect("0.0", String(m_flow_vis, significantDigits=sigDigits_m_flow)), horizontalAlignment = TextAlignment.Left)
      
      
      }, coordinateSystem(preserveAspectRatio = false, extent = {{-120, -40}, {120, 40}})));
  
  
end ShowFlowRefArrAndKey;