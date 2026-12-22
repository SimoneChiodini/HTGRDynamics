within HTGRDynamics.BalanceOfPlant.ComponentTests;

model Test_LPFWH
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP LPFWH(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 593, Np = 2, L = 9.53, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 1.639e7, ps_nom(displayUnit = "bar") = 290000, pt_nom(displayUnit = "bar") = 2200000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 4297.1025, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ms_nom = 30.38, mt_nom = 46.62, hsi_nom(displayUnit = "kJ/kg") = 1.1468e6, hso_nom(displayUnit = "kJ/kg") = 556100, hti_nom(displayUnit = "kJ/kg") = 195000, hto_nom(displayUnit = "kJ/kg") = 546700) annotation(
    Placement(transformation(origin = {0, -1}, extent = {{-32, -31}, {32, 31}})));
  ThermoPower.Water.SourceMassFlow sourceMassFlow(w0 = 30.38, p0 = 290000, h = 1146.8e3) annotation(
    Placement(transformation(extent = {{-52, 66}, {-32, 86}})));
  ThermoPower.Water.SourceMassFlow sourceMassFlow1(w0 = 46.62, p0 = 2200000, h(displayUnit = "J/kg") = 195e3) annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {78, 0})));
  ThermoPower.Water.SinkPressure sinkPressure(p0 = 2200000) annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {-70, 0})));
  ThermoPower.Water.SinkPressure sinkPressure1(p0 = 290000) annotation(
    Placement(transformation(extent = {{20, -78}, {40, -58}})));
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{54, 60}, {74, 80}})));
  ThermoPower.Water.SensT1 sensT1_1 annotation(
    Placement(transformation(extent = {{-54, 12}, {-34, 32}})));
  ThermoPower.Water.SensT1 sensT1_2 annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {18, -40})));
  //parameter Real Cf_t(fixed=false, start = 0.1e5);
equation
  connect(sourceMassFlow.flange, LPFWH.flangeA) annotation(
    Line(points = {{-32, 76}, {-14, 76}, {-14, 66}, {0, 66}, {0, 23.18}}, color = {0, 0, 255}));
  connect(sourceMassFlow1.flange, LPFWH.flangeA1) annotation(
    Line(points = {{68, 7.77156e-16}, {46.8, 7.77156e-16}, {46.8, -1}, {25.6, -1}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB1, sinkPressure.flange) annotation(
    Line(points = {{-24.96, -1}, {-42, -1}, {-42, 0}, {-60, 0}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB, sinkPressure1.flange) annotation(
    Line(points = {{0, -25.8}, {0, -68}, {20, -68}}, color = {0, 0, 255}));
  connect(sensT1_1.flange, sinkPressure.flange) annotation(
    Line(points = {{-44, 18}, {-44, 0}, {-60, 0}, {-60, -1.66533e-15}}, color = {0, 0, 255}));
  connect(sensT1_2.flange, sinkPressure1.flange) annotation(
    Line(points = {{14, -40}, {8, -40}, {8, -38}, {0, -38}, {0, -68}, {20, -68}}, color = {0, 0, 255}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Diagram(coordinateSystem(preserveAspectRatio = false)));
end Test_LPFWH;
