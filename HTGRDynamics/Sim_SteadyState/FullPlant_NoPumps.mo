within HTGRDynamics.Sim_SteadyState;

model FullPlant_NoPumps
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{78, 54}, {98, 74}})));
  HTGRDynamics.BalanceOfPlant.BoP_NoPumps bop annotation(
    Placement(transformation(origin = {16.4, -5.6}, extent = {{41.6, -30.4}, {105.6, 33.6}})));
  Modelica.Blocks.Sources.Constant control_rod(k = 0) annotation(
    Placement(visible = true, transformation(origin = {-98, 6}, extent = {{4, -4}, {-4, 4}}, rotation = 0)));
  Modelica.Blocks.Sources.Constant source(k = 0) annotation(
    Placement(visible = true, transformation(origin = {-100, -14}, extent = {{4, -4}, {-4, 4}}, rotation = 0)));
  HTGRDynamics.SteamGenerator.HCOTSG hcotsg(SecondarySide(pstart = 16000000, hstartin(displayUnit = "kJ/kg") = 1000000, hstartout(displayUnit = "kJ/kg") = 3450000)) annotation(
    Placement(transformation(extent = {{-54, -40}, {24, 38}})));
  Thesis_work.Core.PBHTGR_core_2 core(redeclare package CoolantMedium = NRGcollection.Media.Gas.Helium, CoolantFlow(Tstartin = 555.15, Tstartout = 1023.15)) annotation(
    Placement(transformation(extent = {{-27, -27}, {27, 27}}, rotation = 180, origin = {-141, 3})));
  ThermoPower.Gas.ThroughMassFlow Circulator_pump(redeclare package Medium = NRGcollection.Media.Gas.Helium, use_in_w0 = true) annotation(
    Placement(transformation(extent = {{-98, -68}, {-122, -44}})));
  Modelica.Blocks.Sources.Constant wnom_He(k = 80) annotation(
    Placement(transformation(extent = {{-112, -44}, {-106, -38}})));
  Modelica.Fluid.Sources.Boundary_pT boundary(redeclare package Medium = NRGcollection.Media.Gas.Helium, p = 6000000, nPorts = 1) annotation(
    Placement(transformation(extent = {{-78, -88}, {-58, -68}})));
equation
  connect(hcotsg.flangeB1, bop.BoP_inlet) annotation(
    Line(points = {{0.6, 29.42}, {0.6, 44}, {34, 44}, {34, 2}, {61, 2}}, color = {0, 0, 255}));
  connect(hcotsg.flangeB, Circulator_pump.inlet) annotation(
    Line(points = {{-30.6, -32.2}, {-30.6, -56}, {-98, -56}}, color = {159, 159, 223}));
  connect(hcotsg.flangeB, boundary.ports[1]) annotation(
    Line(points = {{-30.6, -32.2}, {-30.6, -56}, {-54, -56}, {-54, -78}, {-58, -78}}, color = {159, 159, 223}));
  connect(wnom_He.y, Circulator_pump.in_w0) annotation(
    Line(points = {{-105.7, -41}, {-102.8, -41}, {-102.8, -50}}, color = {0, 0, 127}));
  connect(Circulator_pump.outlet, core.inlet) annotation(
    Line(points = {{-122, -56}, {-141, -56}, {-141, -24}}, color = {159, 159, 223}));
  connect(core.outlet, hcotsg.flangeA) annotation(
    Line(points = {{-141, 30.54}, {-141, 50}, {-30.6, 50}, {-30.6, 29.42}}, color = {159, 159, 223}));
  connect(source.y, core.h_rod) annotation(
    Line(points = {{-104.4, -14}, {-108, -14}, {-108, -10.5}, {-116.7, -10.5}}, color = {0, 0, 127}));
  connect(control_rod.y, core.S) annotation(
    Line(points = {{-102.4, 6}, {-108, 6}, {-108, -2.4}, {-116.7, -2.4}}, color = {0, 0, 127}));
  connect(bop.BoP_outlet, hcotsg.flangeA1) annotation(
    Line(points = {{61, -16}, {37, -16}, {37, -56}, {2, -56}, {2, -32}}, color = {0, 0, 255}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Diagram(coordinateSystem(preserveAspectRatio = false)));
end FullPlant_NoPumps;
