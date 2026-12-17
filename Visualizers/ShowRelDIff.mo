within FluidSystemComponents.Visualizers;

model ShowRelDIff
  /*-----------------------------------
      parameters
  -----------------------------------*/
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisRelDiff switchUnitRelDiff =FluidSystemComponents.Visualizers.Types.SwitchUnitVisRelDiff.nond;
  
  parameter Boolean use_u_value=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  parameter Boolean use_u_valueBase=false annotation(
    Evaluate=true, HideResult=true, choices(checkBox=true));
  
  parameter Integer sigDigits = 4;
  
  //-----
  parameter Boolean use_ref_value=if (use_u_value==false) then true else false;
  parameter Boolean use_ref_valueBase=if (use_u_valueBase==false) then true else false;
  
  
  //----------------------------------------
  // replaceable variables
  //----------------------------------------
  replaceable Real value annotation(
    Dialog(enable=use_ref_value));
  replaceable Real valueBase annotation(
    Dialog(enable=use_ref_valueBase));
  
  
  //----------------------------------------
  // variables
  //----------------------------------------
  Real relDiff;
  
  //----------------------------------------
  // interfaces
  //----------------------------------------
  Modelica.Blocks.Interfaces.RealInput u_value if use_u_value annotation(
    Placement(transformation(origin = {-60, 120}, extent = {{-20, -20}, {20, 20}}, rotation = -90), iconTransformation(origin = {-80, 90}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));
  Modelica.Blocks.Interfaces.RealInput u_valueBase if use_u_valueBase annotation(
    Placement(transformation(origin = {-20, 120}, extent = {{-20, -20}, {20, 20}}, rotation = -90), iconTransformation(origin = {-40, 90}, extent = {{-10, -10}, {10, 10}}, rotation = -90)));


  /* ******************************************************************************** */
equation
  //-----
  if(use_u_value)then
    value=u_value;
  end if;
  //-----
  if(use_u_valueBase)then
    value=u_valueBase;
  end if;
  
  //----------
  if (switchUnitRelDiff==FluidSystemComponents.Visualizers.Types.SwitchUnitVisRelDiff.percent)then
    relDiff= (value/valueBase-1)*100;
  else
    relDiff= value/valueBase-1;
  end if;
  
    
  annotation(
    defaultComponentName = "ShowRelDiff",
    Diagram,
    Icon(graphics = {
      Rectangle(origin = {0, 40}, fillColor = {246, 245, 244}, pattern = LinePattern.None,  fillPattern = FillPattern.Solid, borderPattern = BorderPattern.Raised, extent = {{-100, 40}, {100, -40}}), 
      
      Text(origin = {0, -20}, extent = {{-100, 10}, {100, -10}}, textString = "%name"),
      
      Text(origin = {0, 41}, extent = {{-100, 31}, {100, -31}}, textString=DynamicSelect("0.0", String(relDiff, significantDigits=sigDigits)),  horizontalAlignment = TextAlignment.Left)
      
      }, 
      
      coordinateSystem(preserveAspectRatio = false, extent = {{-100, -40}, {100, 80}})));


end ShowRelDIff;