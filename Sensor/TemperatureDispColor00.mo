within FluidSystemComponents.Sensor;

model TemperatureDispColor00
    //----------------------------------------
  // Import
  //----------------------------------------
  import Colors = Modelica.Mechanics.MultiBody.Visualizers.Colors;
  import units= Modelica.Units.SI;
  
  //----------------------------------------
  // replaceable
  //----------------------------------------
  replaceable package Medium =
      Modelica.Media.Interfaces.PartialMedium "Medium in the component"
      annotation (choicesAllMatching = true);
  
  //----------------------------------------
  // parameter
  //----------------------------------------
  parameter Real colorMap[:, 3] = Colors.ColorMaps.jet() annotation(
    HideResult = true,
    Dialog(tab = "Visualization", group = "Icon"));
  
  parameter Integer sigDigits_T(min = 1) = 5 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Modelica.Units.SI.Temperature TcontourMin = 273.15 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  parameter Modelica.Units.SI.Temperature TcontourMax = 373.15 "" annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  
  parameter FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature switchUnitT = FluidSystemComponents.Visualizers.Types.SwitchUnitVisTemperature.K annotation(
    Dialog(tab = "Visualization", group = "Temperature"));
  
  //----------------------------------------
  // variables
  //----------------------------------------
  Real vecRGB[3];
  Real valDisp(final quantity="ThermodynamicTemperature",
               final unit = "K", displayUnit = "degC", min=0);
  units.Temperature Tvis(start=288.15);
  
  
  Medium.BaseProperties medium(p(min = 0.0 + 1.0e-10), T(min = 0.0 + 1.0e-10), h(min = 0.0 + 1.0e-10)) "";
  
  
  //----------------------------------------
  // interface
  //----------------------------------------
  Modelica.Fluid.Interfaces.FluidPort_a port(redeclare package Medium=Medium) annotation(
    Placement(visible = true, transformation(origin = {-100, 0}, extent = {{-10, -10}, {10, 10}}, rotation = 0), iconTransformation(origin = {-100, -2}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
equation
  //
  port.m_flow=0;
  port.h_outflow = medium.h;
  port.Xi_outflow = medium.Xi;
  port.C_outflow = zeros(Medium.nC);
  
  medium.h=inStream(port.h_outflow);
  medium.Xi=inStream(port.Xi_outflow);
  
  
  medium.p= port.p;
  
  valDisp = Medium.temperature(Medium.setState_phX(port.p, inStream(port.h_outflow), inStream(port.Xi_outflow)));
  //
  vecRGB = Colors.scalarToColor(valDisp, TcontourMin, TcontourMax, colorMap);
  
//-------------------------
  if (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.K) then
    Tvis = medium.T;
  elseif (switchUnitT ==Visualizers.Types.SwitchUnitVisTemperature.degC) then
    Tvis = medium.T-273.15;
  else
    Tvis = medium.T;
  end if;
//-------------------------

  
  
annotation(
    Icon(coordinateSystem(preserveAspectRatio = false, extent = {{-100, -40}, {100, 40}}), 
    graphics = {
      Rectangle( fillColor = DynamicSelect({222, 221, 218}, {vecRGB[1], vecRGB[2], vecRGB[3]}), pattern = LinePattern.None, fillPattern = FillPattern.Solid, extent = {{-100, 40}, {100, -40}}), Rectangle(origin = {0, -60}, fillColor = {255, 255, 255}, pattern = LinePattern.None, fillPattern = FillPattern.Solid, extent = {{-100, 20}, {100, -20}}),
      
      
      
      Text(origin = {21, -61}, extent = {{-79, 17}, {79, -17}}, textString=DynamicSelect("0.0", String(Tvis, significantDigits=sigDigits_T)), horizontalAlignment = TextAlignment.Left), Text(origin = {-81, -59}, extent = {{19, -21}, {-19, 21}}, textString = "T=",  horizontalAlignment = TextAlignment.Left)
      
      }
      ),
    defaultComponentName = "Temperature"
    );


end TemperatureDispColor00;