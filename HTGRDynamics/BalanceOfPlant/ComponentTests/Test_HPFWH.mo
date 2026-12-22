within HTGRDynamics.BalanceOfPlant.ComponentTests;

model Test_HPFWH
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP hp_fw(Nt = 831, Np = 2, L = 5.93, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom = 26540000, ms_nom = 27.4, mt_nom = 77, ps_nom = 2550000, pt_nom = 16700000, hsi_nom(displayUnit = "kJ/kg") = 1.86043e6, hso_nom(displayUnit = "kJ/kg") = 891820, hti_nom(displayUnit = "kJ/kg") = 567390, hto_nom(displayUnit = "kJ/kg") = 912070, dpt_nom = 54600, Cf_t = 1434.8381, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter) annotation(
    Placement(transformation(extent = {{-28, -30}, {28, 28}})));
  ThermoPower.Water.SourceMassFlow sourceMassFlow(w0 = 27.4, p0 = 2550000, h(displayUnit = "kJ/kg") = 1860430) annotation(
    Placement(transformation(extent = {{-44, 62}, {-24, 82}})));
  ThermoPower.Water.SourceMassFlow sourceMassFlow1(w0 = 77, p0 = 16700000, h(displayUnit = "kJ/kg") = 567390) annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {76, 0})));
  ThermoPower.Water.SinkPressure sinkPressure1(p0 = 16700000) annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 180, origin = {-66, 0})));
  ThermoPower.Water.SinkPressure sinkPressure2(p0 = 2550000) annotation(
    Placement(transformation(extent = {{18, -78}, {38, -58}})));
  //parameter Real Cf_t(fixed=false, start = 0.1e5);
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{46, 56}, {66, 76}})));
  ThermoPower.Water.SensT1 sensT1_1 annotation(
    Placement(transformation(extent = {{-50, 8}, {-30, 28}})));
  ThermoPower.Water.SensT1 sensT1_2 annotation(
    Placement(transformation(extent = {{-10, -10}, {10, 10}}, rotation = 270, origin = {4, -44})));
equation
  connect(sourceMassFlow.flange, hp_fw.flangeA) annotation(
    Line(points = {{-24, 72}, {-12, 72}, {-12, 34}, {0, 34}, {0, 21.62}}, color = {0, 0, 255}));
  connect(hp_fw.flangeA1, sourceMassFlow1.flange) annotation(
    Line(points = {{22.4, -1}, {46, -1}, {46, 0}, {66, 0}}, color = {0, 0, 255}));
  connect(hp_fw.flangeB1, sinkPressure1.flange) annotation(
    Line(points = {{-21.84, -1}, {-38, -1}, {-38, 0}, {-56, 0}}, color = {0, 0, 255}));
  connect(hp_fw.flangeB, sinkPressure2.flange) annotation(
    Line(points = {{3.55271e-15, -24.2}, {3.55271e-15, -68}, {18, -68}}, color = {0, 0, 255}));
  connect(hp_fw.flangeB1, sensT1_1.flange) annotation(
    Line(points = {{-21.84, -1}, {-40, -1}, {-40, 14}}, color = {0, 0, 255}));
  connect(hp_fw.flangeB, sensT1_2.flange) annotation(
    Line(points = {{3.55271e-15, -24.2}, {3.55271e-15, -34.1}, {-2.22045e-16, -34.1}, {-2.22045e-16, -44}}, color = {0, 0, 255}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Diagram(coordinateSystem(preserveAspectRatio = false)));
end Test_HPFWH;
