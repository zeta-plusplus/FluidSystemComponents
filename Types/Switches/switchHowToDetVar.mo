within FluidSystemComponents.Types.Switches;

type switchHowToDetVar = enumeration
(
  param "set by parameter", 
  viaRealInput "set by RealInput port", 
  asCalculated "calculated as a result of other constraints and eqns",
  redeclareReplaceableVar "redeclare replaceable variable"
) annotation(
  Documentation(info = "<html>

</html>"));
