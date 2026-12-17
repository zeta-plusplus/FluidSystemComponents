within FluidSystemComponents.Visualizers;

model ShowStateRefArrAndKey
  //----------------------------------------
  // parameter
  //----------------------------------------
  replaceable String stringVector[:] "";
  replaceable Real varVector[:] "";
  
  parameter String tytleString = "tytleString";
  parameter String keyString_p = "keyString_p";
  parameter String keyString_T = "keyString_T";
  
  //----------
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisPressure switchUnitP = FluidSystemComponents.Visualizers.Types.SwitchUnitVisPressure.kPa annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  parameter Integer sigDigits_p(min = 1) = 4 "" annotation(
    Dialog(tab = "Visualization", group = "Pressure"));
  
  //----------
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature switchUnitT = FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature.K annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Integer sigDigits_T(min = 1) = 5 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  Modelica.Units.SI.Pressure value_p;
  Integer index_value_p;
  Modelica.Units.SI.Temperature value_T;
  Integer index_value_T;
  
  Real pVis(start=1e5);
  Real Tvis(start=288.15);
  
equation
  //-------------------------
  index_value_p =Utilities.f_indexByName00(stringVector, keyString_p);
  index_value_T =Utilities.f_indexByName00(stringVector, keyString_T);
  //-------------------------
  value_p = varVector[index_value_p];
  value_T = varVector[index_value_T];
  
  //-------------------------
  if (switchUnitP ==Visualizers.Types.SwitchUnitVisPressure.kPa) then
    pVis = value_p/1000.0;
  else
    pVis = value_p;
  end if;
//-------------------------
  if (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.K) then
    Tvis = value_T;
  elseif (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.degC) then
    Tvis = value_T-273.15;
  else
    Tvis = value_T;
  end if;
//-------------------------

  annotation(
    defaultComponentName = "VisState",
    Diagram(graphics),
    Icon(graphics = {
      Rectangle(fillColor = {246, 245, 244}, pattern = LinePattern.None,  fillPattern = FillPattern.Solid, borderPattern = BorderPattern.Raised, extent = {{-100, 60}, {100, -60}}), 
      Text(origin = {0, 80}, extent = {{-100, 10}, {100, -10}}, textString = "%{tytleString}"),
      Text(origin = {0, -80}, extent = {{-100, 10}, {100, -10}}, textString = "%{keyString_p}"), 
      Text(origin = {0, -110}, extent = {{-100, 10}, {100, -10}},  textString = "keyString_T"),
      
      Text(origin = {-69, 35}, extent = {{-31, 25}, {31, -25}}, textString = "p=", horizontalAlignment = TextAlignment.Right),
    
      Text(origin = {36, 32}, extent = {{-64, 25}, {64, -25}}, textString=DynamicSelect("0.0", String(pVis, significantDigits=sigDigits_p)), horizontalAlignment = TextAlignment.Left),
    
      Text(origin = {-69, -24}, extent = {{-31, 24}, {31, -24}}, textString = "T=", horizontalAlignment = TextAlignment.Right),
    
      Text(origin = {37, -25}, extent = {{-63, 25}, {63, -25}}, textString=DynamicSelect("0.0", String(Tvis, significantDigits=sigDigits_T)), horizontalAlignment = TextAlignment.Left)
    
      
      }, coordinateSystem(preserveAspectRatio = false, extent = {{-100, -60}, {100, 60}})));
  
  
end ShowStateRefArrAndKey;