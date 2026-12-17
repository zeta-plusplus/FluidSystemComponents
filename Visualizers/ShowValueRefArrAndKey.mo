within FluidSystemComponents.Visualizers;

model ShowValueRefArrAndKey
  //----------------------------------------
  // parameter
  //----------------------------------------
  parameter String keyString = "keyString";
  replaceable String stringVector[:] "";
  replaceable Real varVector[:] "";
  
  parameter Integer sigDigits = 4;
  
  //----------------------------------------
  // variables
  //----------------------------------------
  Real value;
  Integer indexValue;
  
equation
  //-------------------------
  indexValue = FluidSystemComponents.Utilities.f_indexByName00(stringVector, keyString);
  //-------------------------
  value = varVector[indexValue];
  
  annotation(
    defaultComponentName = "ShowVariableFromArr",
    Diagram,
    Icon(graphics = {
      Rectangle(fillColor = {235, 235, 235}, pattern = LinePattern.None,  fillPattern = FillPattern.Solid, borderPattern = BorderPattern.Raised, extent = {{-100, 40}, {100, -40}}), 
      
      Text(origin = {0, 60}, extent = {{-100, 10}, {100, -10}}, textString = "%name"), 
      
      Text(origin = {0, -60}, extent = {{-100, 10}, {100, -10}}, textString = "%keyString"),
      
      Text(origin = {0, 1}, extent = {{-100, 31}, {100, -31}}, textString=DynamicSelect("0.0", String(value, significantDigits=sigDigits)),  horizontalAlignment = TextAlignment.Left)
      
      }, 
      
      coordinateSystem(preserveAspectRatio = false, extent = {{-100, -80}, {100, 80}})));


end ShowValueRefArrAndKey;