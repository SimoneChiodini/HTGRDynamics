within HTGRDynamics.Sim_SteadyState.Archive;

model FullPlant_WithPumps_NotWorking
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{98, 60}, {118, 80}})));
  Modelica.Blocks.Sources.Constant control_rod(k = 0) annotation(
    Placement(visible = true, transformation(origin = {-192, 18}, extent = {{-4, -4}, {4, 4}}, rotation = 0)));
  Modelica.Blocks.Sources.Constant source(k = 0) annotation(
    Placement(visible = true, transformation(origin = {-192, 2}, extent = {{-4, -4}, {4, 4}}, rotation = 0)));
  HTGRDynamics.SteamGenerator.HCOTSG hcotsg(SecondarySide(pstart = 16000000, hstartin(displayUnit = "kJ/kg") = 1000000, hstartout(displayUnit = "kJ/kg") = 3450000)) annotation(
    Placement(transformation(extent = {{-54, -40}, {24, 38}})));
  Thesis_work.Core.PBHTGR_core_2 core(redeclare package CoolantMedium = NRGcollection.Media.Gas.Helium, Pnom = 19154000, CoolantFlow(pstart = 6000000, Tstartin = 555.82, Tstartout = 1023.15), neutronicKinetics_mod(P(start = 194154000, fixed = true))) annotation(
    Placement(transformation(extent = {{-180, -26}, {-126, 28}})));
  ThermoPower.Gas.ThroughMassFlow Circulator_pump(redeclare package Medium = NRGcollection.Media.Gas.Helium, use_in_w0 = true) annotation(
    Placement(transformation(extent = {{-98, -68}, {-122, -44}})));
  Modelica.Blocks.Sources.Constant wnom_He(k = 80) annotation(
    Placement(transformation(extent = {{-112, -44}, {-106, -38}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = NRGcollection.Media.Gas.Helium, p = 6000000, nPorts = 1) annotation(
    Placement(transformation(extent = {{-78, -88}, {-58, -68}})));
  HTGRDynamics.BalanceOfPlant.BoP_WithPumps bop annotation(
    Placement(transformation(extent = {{50, -38}, {128, 40}})));
equation
  connect(core.outlet, hcotsg.flangeA) annotation(
    Line(points = {{-153, -26.54}, {-153, -38}, {-116, -38}, {-116, 50}, {-30.6, 50}, {-30.6, 29.42}}, color = {159, 159, 223}));
  connect(core.S, source.y) annotation(
    Line(points = {{-177.3, 6.4}, {-182, 6.4}, {-182, 2}, {-187.6, 2}}, color = {0, 0, 127}));
  connect(core.h_rod, control_rod.y) annotation(
    Line(points = {{-177.3, 14.5}, {-180, 14.5}, {-180, 18}, {-187.6, 18}}, color = {0, 0, 127}));
  connect(hcotsg.flangeB, Circulator_pump.inlet) annotation(
    Line(points = {{-30.6, -32.2}, {-30.6, -56}, {-98, -56}}, color = {159, 159, 223}));
  connect(Circulator_pump.outlet, core.inlet) annotation(
    Line(points = {{-122, -56}, {-208, -56}, {-208, 48}, {-153, 48}, {-153, 28}}, color = {159, 159, 223}));
  connect(hcotsg.flangeB, boundary.ports[1]) annotation(
    Line(points = {{-30.6, -32.2}, {-30.6, -56}, {-54, -56}, {-54, -78}, {-58, -78}}, color = {159, 159, 223}));
  connect(wnom_He.y, Circulator_pump.in_w0) annotation(
    Line(points = {{-105.7, -41}, {-102.8, -41}, {-102.8, -50}}, color = {0, 0, 127}));
  connect(hcotsg.flangeB1, bop.BoP_inlet) annotation(
    Line(points = {{0.6, 29.42}, {0.6, 50}, {44, 50}, {44, 8.8}, {53.9, 8.8}}, color = {0, 0, 255}));
  connect(bop.BoP_outlet, hcotsg.flangeA1) annotation(
    Line(points = {{53.9, -13.04}, {48, -13.04}, {48, -48}, {0, -48}, {0, -32.2}, {1.38, -32.2}}, color = {0, 0, 255}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Diagram(coordinateSystem(preserveAspectRatio = false)),
    experiment(StopTime = 5000, Tolerance = 0.001, __Dymola_Algorithm = "Dassl"));
end FullPlant_WithPumps_NotWorking;
