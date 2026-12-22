within HTGRDynamics.BalanceOfPlant.ComponentTests;

model Test_HPT
  ThermoPower.Water.SourceMassFlow Source_Steam(w0 = 77, p0(displayUnit = "MPa") = 16700000, use_T = true, T(displayUnit = "K") = 839.15, redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-124, 22}, extent = {{-10, -10}, {10, 10}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.SteamTurbine_variableEta HPT(PRstart = 161/26.5, eta_mech = 0.98, redeclare package Medium = ThermoPower.Water.StandardWater, pin(start = 16100000, displayUnit = "bar", fixed = true), eta_iso_nom = 0.87255, Kt = Kt1, wnom = 59.29, pnom(displayUnit = "bar") = 16100000) annotation(
    Placement(transformation(origin = {-57, -12}, extent = {{-11, -12}, {11, 12}})));
  ThermoPower.Water.ValveLin valveLin(Kv = 59.25/5e5) annotation(
    Placement(transformation(extent = {{-88, -6}, {-76, 6}})));
  Modelica.Blocks.Sources.Constant const(k = 1) annotation(
    Placement(transformation(extent = {{-86, 24}, {-80, 30}})));
  parameter Real Kt1(fixed = false, start = 0.1);
  Modelica.Mechanics.Rotational.Sensors.PowerSensor Power_sensor annotation(
    Placement(transformation(origin = {102, -12}, extent = {{6, -6}, {-6, 6}}, rotation = -180)));
  ThermoPower.Electrical.Generator Electrical_generator(Pnom(displayUnit = "MW") = 70000000, eta = 1) annotation(
    Placement(transformation(origin = {126, -12}, extent = {{-10, -10}, {10, 10}})));
  ThermoPower.Electrical.Load load(Pnom = 70e6, usePowerInput = true) annotation(
    Placement(transformation(extent = {{162, -52}, {142, -32}})));
  ThermoPower.Water.SensP p_HPT_out annotation(
    Placement(transformation(extent = {{-54, 16}, {-44, 26}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.MoistureSeparator Moisture_separator(redeclare package Medium = ThermoPower.Water.StandardWater, min_nom = 52.77) annotation(
    Placement(transformation(origin = {-27, 18}, extent = {{-9, -8}, {9, 8}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP Reheater(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 12778, Np = 2, L = 14, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 31855000, pt_nom(displayUnit = "bar") = 2650000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 31.89197, hshell = 20000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB, redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ps_nom(displayUnit = "bar") = 16700000, ms_nom = 17.7, mt_nom = 51.99, hsi_nom(displayUnit = "kJ/kg") = 3476500, hso_nom(displayUnit = "kJ/kg") = 1677800, hti_nom(displayUnit = "kJ/kg") = 2802500, hto_nom(displayUnit = "kJ/kg") = 3444740) annotation(
    Placement(transformation(origin = {20, 18}, extent = {{14, -14}, {-14, 14}})));
  ThermoPower.Water.SensP p_moisture_out annotation(
    Placement(transformation(extent = {{-4, -4}, {4, 4}}, rotation = 0, origin = {-6, 28})));
  ThermoPower.Water.SensP p_reheater_out annotation(
    Placement(transformation(extent = {{-4, -4}, {4, 4}}, rotation = 0, origin = {48, 26})));
  ThermoPower.Water.SinkPressure sinkPressure1(p0 = 2650000) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 0, origin = {71, 19})));
  ThermoPower.Water.FlowSplit Flow_split1(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-99, 23}, extent = {{-5, -5}, {5, 5}})));
  ThermoPower.Water.SinkPressure sinkPressure2(p0 = 16700000) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 0, origin = {39, -25})));
  ThermoPower.Water.SinkPressure sinkPressure3(p0 = 2650000) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 0, origin = {-31, -29})));
  ThermoPower.Water.FlowSplit Flow_split2(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-43, 7}, extent = {{-5, -5}, {5, 5}})));
  ThermoPower.Water.SinkPressure sinkPressure4(p0 = 2650000) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 0, origin = {-13, -3})));
equation
  connect(valveLin.outlet, HPT.inlet) annotation(
    Line(points = {{-76, 0}, {-72, 0}, {-72, -2.4}, {-65.8, -2.4}}, color = {0, 0, 255}));
  connect(const.y, valveLin.cmd) annotation(
    Line(points = {{-79.7, 27}, {-76, 27}, {-76, 18}, {-82, 18}, {-82, 4.8}}, color = {0, 0, 127}));
  connect(Power_sensor.flange_b, Electrical_generator.shaft) annotation(
    Line(points = {{108, -12}, {117.4, -12}}));
  connect(Electrical_generator.port, load.port) annotation(
    Line(points = {{134.6, -12}, {152, -12}, {152, -33.4}}, color = {0, 0, 255}, thickness = 0.5));
  connect(HPT.shaft_b, Power_sensor.flange_a) annotation(
    Line(points = {{-49.96, -12}, {96, -12}}, color = {0, 0, 0}));
  connect(Power_sensor.power, load.referencePower) annotation(
    Line(points = {{97.2, -5.4}, {97.2, 2}, {174, 2}, {174, -42}, {155.3, -42}}, color = {0, 0, 127}));
  connect(Moisture_separator.steam, Reheater.flangeA1) annotation(
    Line(points = {{-18, 18}, {8.8, 18}}, color = {0, 0, 255}));
  connect(p_moisture_out.flange, Reheater.flangeA1) annotation(
    Line(points = {{-6, 26.4}, {-6, 18}, {8.8, 18}}, color = {0, 0, 255}));
  connect(Reheater.flangeB1, sinkPressure1.flange) annotation(
    Line(points = {{30.92, 18}, {30.92, 19}, {64, 19}}, color = {0, 0, 255}));
  connect(p_reheater_out.flange, sinkPressure1.flange) annotation(
    Line(points = {{48, 24.4}, {48, 19}, {64, 19}}, color = {0, 0, 255}));
  connect(Source_Steam.flange, Flow_split1.in1) annotation(
    Line(points = {{-114, 22}, {-114, 23}, {-102, 23}}, color = {0, 0, 255}));
  connect(Flow_split1.out2, valveLin.inlet) annotation(
    Line(points = {{-96, 21}, {-96, 0}, {-88, 0}}, color = {0, 0, 255}));
  connect(Flow_split1.out1, Reheater.flangeA) annotation(
    Line(points = {{-96, 25}, {-94, 25}, {-94, 54}, {20, 54}, {20, 28.92}}, color = {0, 0, 255}));
  connect(Reheater.flangeB, sinkPressure2.flange) annotation(
    Line(points = {{20, 6.8}, {20, -25}, {32, -25}}, color = {0, 0, 255}));
  connect(HPT.outlet, Flow_split2.in1) annotation(
    Line(points = {{-48.2, -2.4}, {-48.2, 4}, {-46, 4}, {-46, 7}}, color = {0, 0, 255}));
  connect(Flow_split2.out1, Moisture_separator.inlet) annotation(
    Line(points = {{-40, 9}, {-40, 18}, {-36, 18}}, color = {0, 0, 255}));
  connect(Moisture_separator.drain, sinkPressure4.flange) annotation(
    Line(points = {{-27, 10}, {-26, 10}, {-26, -3}, {-20, -3}}, color = {0, 0, 255}));
  connect(Flow_split2.out2, sinkPressure3.flange) annotation(
    Line(points = {{-40, 5}, {-40, -29}, {-38, -29}}, color = {0, 0, 255}));
  connect(p_HPT_out.flange, Moisture_separator.inlet) annotation(
    Line(points = {{-49, 19}, {-49, 14}, {-40, 14}, {-40, 18}, {-36, 18}}, color = {0, 0, 255}));
  annotation(
    Icon(coordinateSystem(preserveAspectRatio = false)),
    Diagram(coordinateSystem(preserveAspectRatio = false)));
end Test_HPT;
