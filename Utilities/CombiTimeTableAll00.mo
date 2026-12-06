within FluidSystemComponents.Utilities;

model CombiTimeTableAll00
  import SI=Modelica.Units.SI;
  import Files= Modelica.Utilities.Files;
  import Strings=Modelica.Utilities.Strings;
  import Modelica.Blocks.Tables.Internal;
  import Streams=Modelica.Utilities.Streams;
  //
  extends Modelica.Blocks.Interfaces.MO(final nout=nColMax);
  //

  /*-----------------------------------
          local functions
  -----------------------------------*/
  function countColumns
    "Number of columns in the header line of the CSV file"
    input Boolean tableOnFile;
    input String fileName;
    input String delim;
    input Integer iRow;
    input Integer iColBegin;
    output Integer n;
  protected
    String line;
  algorithm
    if tableOnFile then
      line := Streams.readLine(fileName, iRow);
      n := Strings.count(line, delim) + 1 - (iColBegin - 1);
    else
      n := 0;
    end if;
  end countColumns;

  function splitHeader
    "Column names of the header line of the CSV file"
    input Boolean tableOnFile;
    input String fileName;
    input String delim;
    input Integer iRow;
    input Integer iColBegin;
    input Integer nColMax;
    output String names[nColMax];
  protected
    String strTemp;
    Integer n;
    Integer iDelim;
  algorithm
    for i in 1:nColMax loop
      names[i] := "NA";
    end for;
    if tableOnFile then
      strTemp := Streams.readLine(fileName, iRow);
      n := Strings.count(strTemp, delim) + 1 - (iColBegin - 1);
      for i in 1:n loop
        if i <= nColMax then
          if i == n then
            names[i] := strTemp;
          else
            iDelim := Strings.find(strTemp, delim);
            names[i] := Strings.substring(strTemp, 1, iDelim - 1);
            strTemp := Strings.substring(strTemp, iDelim + 1, Strings.length(strTemp));
          end if;
        end if;
      end for;
    end if;
  end splitHeader;

  /*-----------------------------------
          parameters
  -----------------------------------*/
  parameter Integer nColMax=10 "number of columns of data array";
  parameter Integer iRowBegin=1 "row data table begins in text";
  parameter Integer iColBegin=1 "colmn data table begins in text";

  parameter Boolean tableOnFile=true
    "= true, if table is defined on file or in function usertab"
    annotation (Dialog(enable = false, group="Table data definition"));

  parameter String strFileName="modelica://FluidSystemComponents/Utilities/Examples/exampleTimeTable01.csv"
    annotation (
      Dialog(
      group="Table data definition",
      enable=true,
      loadSelector(filter="CSV files (*.csv);;Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  parameter String fileName=Modelica.Utilities.Files.loadResource(strFileName) "Modelica.Utilities.Files.loadResource(string),File where matrix is stored"
    annotation (
      HideResult = false,
      Dialog(
      group="Table data definition",
      enable=false,
      loadSelector(filter="CSV files (*.csv);;Text files (*.txt);;MATLAB MAT-files (*.mat)",
          caption="Open file in which table is present")));

  //-----
  parameter String tableName="table01"
    "Table name on file or in function usertab (see docu)"
    annotation (Dialog(group="Table data definition",enable=tableOnFile));

  parameter Boolean verboseRead=true
    "= true, if info message that file is loading is to be printed"
    annotation (Dialog(group="Table data definition",enable=tableOnFile));

  //
  parameter String strDelim=","
    ""
    annotation (Dialog(group="Table data interpretation"));

  parameter Integer nHeaderLines = 1
  "Number of header lines to ignore for CSV file"
  annotation (Dialog(group="Table data definition"));

  parameter Integer columns[:]=integer(linspace(1, nColMax, nColMax))
    "Columns of table to be interpolated"
    annotation (Dialog(enable=false, group="Table data interpretation",
    groupImage="modelica://Modelica/Resources/Images/Blocks/Sources/CombiTimeTable.png"));

  //
  parameter Modelica.Blocks.Types.Smoothness smoothness=Modelica.Blocks.Types.Smoothness.LinearSegments
    "Smoothness of table interpolation"
    annotation (Dialog(group="Table data interpretation"));
  parameter Modelica.Blocks.Types.Extrapolation extrapolation=Modelica.Blocks.Types.Extrapolation.LastTwoPoints
    "Extrapolation of data outside the definition range"
    annotation (Dialog(group="Table data interpretation"));
  parameter SI.Time timeScale(
    min=Modelica.Constants.eps)=1 "Time scale of first table column"
    annotation (Dialog(group="Table data interpretation"), Evaluate=true);
  parameter Real offset[:]={0} "Offsets of output signals"
    annotation (Dialog(group="Table data interpretation"));
  parameter SI.Time startTime=0
    "Output = offset for time < startTime"
    annotation (Dialog(group="Table data interpretation"));
  parameter SI.Time shiftTime=startTime
    "Shift time of first table column"
    annotation (Dialog(group="Table data interpretation"));
  parameter Modelica.Blocks.Types.TimeEvents timeEvents=Modelica.Blocks.Types.TimeEvents.NoTimeEvents
    "Time event handling of table interpolation"
    annotation (Dialog(group="Table data interpretation", enable=smoothness == Modelica.Blocks.Types.Smoothness.LinearSegments));
  parameter Boolean verboseExtrapolation=false
    "= true, if warning messages are to be printed if time is outside the table definition range"
    annotation (Dialog(group="Table data interpretation", enable=extrapolation == Modelica.Blocks.Types.Extrapolation.LastTwoPoints or extrapolation == Modelica.Blocks.Types.Extrapolation.HoldLastPoint));

  /*-----------------------------------
          derived parameters
  -----------------------------------*/
  final parameter Integer nColumns = countColumns(tableOnFile, fileName, strDelim, iRowBegin, iColBegin)
    "Number of columns found in the header line";
  final parameter String y_names[nColMax] = splitHeader(tableOnFile, fileName, strDelim, iRowBegin, iColBegin, nColMax)
    "Column names found in the header line";
  final parameter Integer colPickedUp[nColMax] = 1:nColMax
    "Columns passed to the table object";

  final parameter Modelica.Blocks.Types.ExternalCombiTimeTable tableID=
      Modelica.Blocks.Types.ExternalCombiTimeTable(
        if tableOnFile then tableName else "NoName",
        if tableOnFile and fileName <> "NoName" and not Modelica.Utilities.Strings.isEmpty(fileName) then fileName else "NoName",
        table,
        startTime/timeScale,
        colPickedUp,
        smoothness,
        extrapolation,
        shiftTime/timeScale,
        if smoothness == Modelica.Blocks.Types.Smoothness.LinearSegments then timeEvents elseif smoothness == Modelica.Blocks.Types.Smoothness.ConstantSegments then Modelica.Blocks.Types.TimeEvents.Always else Modelica.Blocks.Types.TimeEvents.NoTimeEvents,
        if tableOnFile then verboseRead else false,
        strDelim,
        nHeaderLines) "External table object";

  final parameter Real t_minScaled = Internal.getTimeTableTmin(tableID);
  final parameter Real t_maxScaled = Internal.getTimeTableTmax(tableID);
  final parameter SI.Time t_min = t_minScaled*timeScale;
  final parameter SI.Time t_max = t_maxScaled*timeScale;

  /*-----------------------------------
          interfaces
  -----------------------------------*/
  Interfaces.StringOutput y_column[nColMax] annotation(
    Placement(transformation(origin = {100, 60}, extent = {{-10, -10}, {10, 10}}), iconTransformation(origin = {110, 60}, extent = {{-10, -10}, {10, 10}})));

//*****************************************************************
protected
  parameter Real table[:, :] = fill(0.0, 0, 2)
    "Table matrix (time = first column; e.g., table=[0, 0; 1, 1; 2, 4])"
    annotation (Dialog(group="Table data definition",enable=not tableOnFile));

  final parameter Real p_offset[nout]=(if size(offset, 1) == 1 then ones(nout)*offset[1] else offset)
    "Offsets of output signals";

  discrete SI.Time nextTimeEvent(start=0, fixed=true)
    "Next time event instant";
  discrete Real nextTimeEventScaled(start=0, fixed=true)
    "Next scaled time event instant";
  Real timeScaled "Scaled time";

//*****************************************************************
equation
  y_column = y_names;

  //--------------------
  if tableOnFile then
    assert(tableName <> "NoName",
      "tableOnFile = true and no table name given");
  else
    assert(size(table, 1) > 0 and size(table, 2) > 0,
      "tableOnFile = false and parameter table is an empty matrix");
  end if;

  if verboseExtrapolation and (
    extrapolation == Modelica.Blocks.Types.Extrapolation.LastTwoPoints or
    extrapolation == Modelica.Blocks.Types.Extrapolation.HoldLastPoint) then
    assert(noEvent(time >= t_min), "
Extrapolation warning: Time (=" + String(time) + ") must be greater or equal
than the minimum abscissa value t_min (=" + String(t_min) + ") defined in the table.
", level=AssertionLevel.warning);
    assert(noEvent(time <= t_max), "
Extrapolation warning: Time (=" + String(time) + ") must be less or equal
than the maximum abscissa value t_max (=" + String(t_max) + ") defined in the table.
", level=AssertionLevel.warning);
  end if;

  timeScaled = time/timeScale;
  when {time >= pre(nextTimeEvent), initial()} then
    nextTimeEventScaled = Internal.getNextTimeEvent(tableID, timeScaled);
    nextTimeEvent = if nextTimeEventScaled < Modelica.Constants.inf then nextTimeEventScaled*timeScale else Modelica.Constants.inf;
  end when;

  if smoothness == Modelica.Blocks.Types.Smoothness.ConstantSegments then
    for i in 1:nout loop
      if (i <= nColumns) then
        y[i] = p_offset[i] + Internal.getTimeTableValueNoDer(tableID, i, timeScaled, nextTimeEventScaled, pre(nextTimeEventScaled));
      else
        y[i] = 0.0;
      end if;
    end for;
  elseif smoothness == Modelica.Blocks.Types.Smoothness.LinearSegments then
    for i in 1:nout loop
      if (i <= nColumns) then
        y[i] = p_offset[i] + Internal.getTimeTableValueNoDer2(tableID, i, timeScaled, nextTimeEventScaled, pre(nextTimeEventScaled));
      else
        y[i] = 0.0;
      end if;
    end for;
  else
    for i in 1:nout loop
      if (i <= nColumns) then
        y[i] = p_offset[i] + Internal.getTimeTableValue(tableID, i, timeScaled, nextTimeEventScaled, pre(nextTimeEventScaled));
      else
        y[i] = 0.0;
      end if;
    end for;
  end if;

  //*****************************************************************
  annotation(
    defaultComponentName = "combiTimeTable",
    Icon(coordinateSystem(preserveAspectRatio = true, extent = {{-100, -100}, {100, 100}}), graphics = {Rectangle(fillColor = {255, 255, 255}, fillPattern = FillPattern.Solid, extent = {{-100, 100}, {100, -100}}), Polygon(lineColor = {192, 192, 192}, fillColor = {192, 192, 192}, fillPattern = FillPattern.Solid, points = {{-80, 90}, {-88, 68}, {-72, 68}, {-80, 90}}), Line(points = {{-80, 68}, {-80, -80}}, color = {192, 192, 192}), Line(points = {{-90, -70}, {82, -70}}, color = {192, 192, 192}), Polygon(lineColor = {192, 192, 192}, fillColor = {192, 192, 192}, fillPattern = FillPattern.Solid, points = {{90, -70}, {68, -62}, {68, -78}, {90, -70}}), Rectangle(lineColor = {255, 255, 255}, fillColor = {255, 215, 136}, fillPattern = FillPattern.Solid, extent = {{-48, -50}, {2, 70}}), Line(points = {{-48, -50}, {-48, 70}, {52, 70}, {52, -50}, {-48, -50}, {-48, -20}, {52, -20}, {52, 10}, {-48, 10}, {-48, 40}, {52, 40}, {52, 70}, {2, 70}, {2, -51}})}));

end CombiTimeTableAll00;