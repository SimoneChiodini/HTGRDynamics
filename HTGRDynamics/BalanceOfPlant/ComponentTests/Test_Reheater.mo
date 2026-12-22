within HTGRDynamics.BalanceOfPlant.ComponentTests;

model Test_Reheater
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP Reheater(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 12778, Np = 2, L = 14, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 31855000, pt_nom(displayUnit = "MPa") = 2650000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 31.89197, hshell = 20000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB, redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ps_nom(displayUnit = "MPa") = 16700000, ms_nom = 17.71, mt_nom = 49.60, hsi_nom(displayUnit = "kJ/kg") = 3476500, hso_nom(displayUnit = "kJ/kg") = 1677800, hti_nom(displayUnit = "kJ/kg") = 2802500, hto_nom(displayUnit = "kJ/kg") = 3444740) annotation(
    Placement(transformation(origin = {-1, -2}, extent = {{31, -32}, {-31, 32}})));
  ThermoPower.Water.SourceMassFlow sourceMassFlow(w0 = 17.71, p0 = 16700000, use_T = false, T = 833.15, h = 3476.5e3) annotation(
    Placement(transformation(extent = {{-64, 58}, {-44, 78}})));
  ThermoPower.Water.SinkPressure sinkPressure(p0 = 16700000) annotation(
    Placement(transformation(extent = {{34, -84}, {54, -64}})));
  ThermoPower.Water.SourceMassFlow sourceMassFlow1(w0 = 49.60, p0 = 2650000, h = 2802.5e3) annotation(
    Placement(transformation(extent = {{-92, -10}, {-72, 10}})));
  ThermoPower.Water.SinkPressure sinkPressure1(p0 = 2650000) annotation(
    Placement(transformation(extent = {{76, -12}, {96, 8}})));
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{52, 66}, {72, 86}})));
  //parameter Real Cf_t(fixed=false, start = 0.1e5);
  ThermoPower.Water.SensT1 sensT1_1 annotation(
    Placement(transformation(extent = {{40, 10}, {60, 30}})));
equation
  connect(sourceMassFlow.flange, Reheater.flangeA) annotation(
    Line(points = {{-44, 68}, {-22, 68}, {-22, 66}, {-1, 66}, {-1, 22.96}}, color = {0, 0, 255}));
  connect(sourceMassFlow1.flange, Reheater.flangeA1) annotation(
    Line(points = {{-72, 0}, {-34, 0}, {-34, -2}, {-25.8, -2}}, color = {0, 0, 255}));
  connect(Reheater.flangeB, sinkPressure.flange) annotation(
    Line(points = {{-1, -27.6}, {-1, -74}, {34, -74}}, color = {0, 0, 255}));
  connect(Reheater.flangeB1, sinkPressure1.flange) annotation(
    Line(points = {{23.18, -2}, {76, -2}}, color = {0, 0, 255}));
  connect(sensT1_1.flange, sinkPressure1.flange) annotation(
    Line(points = {{50, 16}, {50, -2}, {76, -2}}, color = {0, 0, 255}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Diagram(coordinateSystem(preserveAspectRatio = false)));
end Test_Reheater;
