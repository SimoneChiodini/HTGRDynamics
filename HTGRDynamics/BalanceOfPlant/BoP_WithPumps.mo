within HTGRDynamics.BalanceOfPlant;

model BoP_WithPumps
  //parameter Real Kt1(fixed = false, start = 0.1);
  //parameter Real Kt2(fixed = false, start = 0.1);
  //parameter Real Kt3(fixed = false, start = 0.1);
  //parameter Real hshell(fixed = false, start = 1000);
  ThermoPower.Water.FlangeA BoP_inlet annotation(
    Placement(transformation(origin = {-193, 43}, extent = {{-15, -15}, {15, 15}}), iconTransformation(origin = {-90, 20}, extent = {{-12, -12}, {12, 12}})));
  ThermoPower.Water.FlangeB BoP_outlet annotation(
    Placement(transformation(origin = {-153, -79}, extent = {{-15, -15}, {15, 15}}), iconTransformation(origin = {-90, -36}, extent = {{-12, -12}, {12, 12}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.SteamTurbine_variableEta HPT(PRstart = 166/26.5, eta_mech = 0.98, redeclare package Medium = ThermoPower.Water.StandardWater, pin(displayUnit = "bar", start = 16100000), eta_iso_nom = 0.87255, wnom = 59.29, pnom(displayUnit = "bar") = 16100000, Kt = 0.002203894825) annotation(
    Placement(transformation(origin = {-81, 20}, extent = {{-11, -12}, {11, 12}})));
  Modelica.Mechanics.Rotational.Sensors.PowerSensor PowerSensor annotation(
    Placement(transformation(origin = {148, 18}, extent = {{6, -6}, {-6, 6}}, rotation = -180)));
  ThermoPower.Electrical.Generator ElectricalGenerator(Pnom(displayUnit = "MW") = 70000000, referenceGenerator = true) annotation(
    Placement(transformation(origin = {172, 18}, extent = {{-10, -10}, {10, 10}})));
  ThermoPower.Water.ValveLin SteamValve(Kv = 59.29/5e5) annotation(
    Placement(transformation(extent = {{-114, 20}, {-102, 32}})));
  ThermoPower.Electrical.Load Load(Pnom(displayUnit = "MW") = 70000000, usePowerInput = true) annotation(
    Placement(transformation(extent = {{208, -10}, {188, 10}})));
  ThermoPower.Water.FlowSplit FlowSplit2(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-55, 37}, extent = {{-5, -5}, {5, 5}})));
  ThermoPower.Water.ValveLin HPTBleedValve(Kv = 7.30/1e5) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 270, origin = {-52, 2})));
  Modelica.Blocks.Sources.Constant const1(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-33, 1})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.MoistureSeparator MoistureSeparator(redeclare package Medium = ThermoPower.Water.StandardWater, min_nom = 52.77) annotation(
    Placement(transformation(origin = {-26, 47}, extent = {{-8, -7}, {8, 7}})));
  ThermoPower.Water.FlowSplit FlowSplit1(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-125, 43}, extent = {{-5, -5}, {5, 5}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP Reheater(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 12778, Np = 2, L = 14, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 31855000, pt_nom(displayUnit = "bar") = 2650000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 31.89197, hshell = 20000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB, redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ps_nom(displayUnit = "bar") = 16700000, ms_nom = 17.7, mt_nom = 51.99, hsi_nom(displayUnit = "kJ/kg") = 3476500, hso_nom(displayUnit = "kJ/kg") = 1677800, hti_nom(displayUnit = "kJ/kg") = 2802500, hto_nom(displayUnit = "kJ/kg") = 3444740) annotation(
    Placement(transformation(origin = {15, 51}, extent = {{13, -13}, {-13, 13}})));
  ThermoPower.Water.ValveLin ReheaterBleedValve(Kv = 17.7/(167e5 - 25.5e5)) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {15, -5})));
  Modelica.Blocks.Sources.Constant const2(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {31, -5})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine1(PRstart = 26.5/3, wnom = 51.99, pnom = 2650000, eta_iso_nom = 0.880655, Kt = 0.011462351, pin(start = 2650000)) annotation(
    Placement(transformation(extent = {{48, 8}, {68, 28}})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine2(PRstart = 30, wnom = 49.04, pnom = 300000, eta_iso_nom = 0.834375, Kt = 0.07688989, pin(start = 300000)) annotation(
    Placement(transformation(extent = {{102, 8}, {122, 28}})));
  ThermoPower.Water.FlowSplit FlowSplit3 annotation(
    Placement(transformation(extent = {{72, 38}, {84, 50}})));
  ThermoPower.Water.ValveLin LPTurbine1BleedValve(Kv = 2.95/5e4) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {87, -5})));
  ThermoPower.Examples.RankineCycle.Models.PrescribedPressureCondenser Condenser(p(displayUnit = "bar") = 10000, Vtot = 100, initOpt = ThermoPower.Choices.Init.Options.fixedState) annotation(
    Placement(transformation(extent = {{124, -60}, {144, -40}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP LPFWH(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 593, Np = 2, L = 9.53, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 16390000, ps_nom(displayUnit = "bar") = 250000, pt_nom(displayUnit = "bar") = 247000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 1743.5, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ms_nom = 27.95, mt_nom = 77, hsi_nom(displayUnit = "kJ/kg") = 1146800, hso_nom(displayUnit = "kJ/kg") = 556500, hti_nom(displayUnit = "kJ/kg") = 332400, hto_nom(displayUnit = "kJ/kg") = 545260) annotation(
    Placement(transformation(origin = {81, -79}, extent = {{-17, -17}, {17, 17}})));
  Modelica.Blocks.Sources.Constant const3(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {101, -5})));
  ThermoPower.Water.FlowJoin FlowJoin3 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {82, -42})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP HPFWH(Nt = 831, Np = 2, L = 5.93, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom = 26540000, ms_nom = 25, mt_nom = 77, ps_nom = 2550000, pt_nom = 16700000, hsi_nom(displayUnit = "kJ/kg") = 1860430, hso_nom(displayUnit = "kJ/kg") = 891820, hti_nom(displayUnit = "kJ/kg") = 567390, hto_nom(displayUnit = "kJ/kg") = 912070, dpt_nom = 54600, Cf_t = 1434.8381, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter) annotation(
    Placement(transformation(extent = {{-54, -96}, {-18, -62}})));
  ThermoPower.Water.ValveLin MixBleedValve(Kv(displayUnit = "(kg/s)/Pa") = 25/23e5, w(start = 24.94)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 0, origin = {16, -116})));
  ThermoPower.Water.FlowJoin FlowJoin1 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {-28, -28})));
  Modelica.Blocks.Sources.Constant const4(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {17, -103})));
  ThermoPower.Water.FlowJoin FlowJoin2 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {-16, -48})));
  ThermoPower.Water.SensT1 T_FW annotation(
    Placement(transformation(extent = {{-88, -76}, {-76, -64}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.FWtank_vectPorts deaerator(N_in = 1, N_out = 1, V = 100, initOpt = ThermoPower.Choices.Init.Options.steadyState, FixedInitPressure = false, pstart = 247000, hout_start = 545.26e3, dp_nom = 40000) annotation(
    Placement(transformation(extent = {{2, -79}, {36, -42}})));
  ThermoPower.Water.FlowJoin FlowJoin4 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {134, -20})));
  ThermoPower.Water.ValveLin LPBleedValve(Kv(displayUnit = "(kg/s)/Pa") = 27.95/(2.5e5 - 0.1e5), w(start = 27.92)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 0, origin = {130, -116})));
  Modelica.Blocks.Sources.Constant const5(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {129, -101})));
  ThermoPower.Water.SensT1 T_LPTurbine1_out annotation(
    Placement(transformation(extent = {{54, 38}, {66, 50}})));
  ThermoPower.Water.SensT1 T_LPTurbine2_out annotation(
    Placement(transformation(extent = {{120, 30}, {132, 42}})));
  ThermoPower.Water.SensT1 T_lpfwh_shell_side_in annotation(
    Placement(transformation(extent = {{86, -58}, {98, -46}})));
  ThermoPower.Water.SensT1 T_lpfwh_shell_side_out annotation(
    Placement(transformation(extent = {{98, -112}, {110, -100}})));
  ThermoPower.Water.SensT1 T_deaerator_in annotation(
    Placement(transformation(extent = {{6, -44}, {18, -32}})));
  ThermoPower.Water.SensT1 T_deaerator_out annotation(
    Placement(transformation(extent = {{20, -88}, {32, -76}})));
  Modelica.Blocks.Sources.Constant const6(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-101, 41})));
  ThermoPower.Water.Pump CNDpump(redeclare function flowCharacteristic = ThermoPower.Functions.PumpCharacteristics.quadraticFlow(q_nom = {0, 0.077794, 0.138590}, head_nom = {37.2931, 25.5432, 0}), rho0(displayUnit = "kg/m3") = 989.79, n0 = 1500, hstart = 191812.3, noInitialPressure = false, w0 = 77, dp0 = 248025.4, n_const = 1569, use_in_n = false, dp(start = 248025.4), outfl(p(start = 258020), m_flow(start = -77), h_outflow(start = 191812.3)), infl(p(start = 10000), m_flow(start = 77), h_outflow(start = 191812.3))) annotation(
    Placement(transformation(extent = {{122, -92}, {106, -76}})));
  ThermoPower.Water.Pump FWpump(redeclare function flowCharacteristic = ThermoPower.Functions.PumpCharacteristics.quadraticFlow(q_nom = {0, 0.082037, 0.146153}, head_nom = {2616.78, 1792.31, 0}), rho0(displayUnit = "kg/m3") = 938.6, n0 = 1500, hstart = 530095, noInitialPressure = false, w0 = 77, dp0 = 16503011, n_const = 1500, use_in_n = false, dp(start = 16503011), outfl(p(start = 16710011), m_flow(start = -77), h_outflow(start = 530095)), infl(p(start = 207000), m_flow(start = 77), h_outflow(start = 530095))) annotation(
    Placement(transformation(extent = {{6, -92}, {-10, -76}})));
equation
  connect(PowerSensor.flange_b, ElectricalGenerator.shaft) annotation(
    Line(points = {{154, 18}, {163.4, 18}}));
  connect(ElectricalGenerator.port, Load.port) annotation(
    Line(points = {{180.6, 18}, {198, 18}, {198, 8.6}}, color = {0, 0, 255}, thickness = 0.5));
  connect(FlowSplit2.in1, HPT.outlet) annotation(
    Line(points = {{-58, 37}, {-62, 37}, {-62, 29.6}, {-72.2, 29.6}}, color = {0, 0, 255}));
  connect(FlowSplit2.out2, HPTBleedValve.inlet) annotation(
    Line(points = {{-52, 35}, {-52, 8}}, color = {0, 0, 255}));
  connect(HPTBleedValve.cmd, const1.y) annotation(
    Line(points = {{-47.2, 2}, {-42, 2}, {-42, 1}, {-36.3, 1}}, color = {0, 0, 127}));
  connect(FlowSplit2.out1, MoistureSeparator.inlet) annotation(
    Line(points = {{-52, 39}, {-52, 47}, {-34, 47}}, color = {0, 0, 255}));
  connect(MoistureSeparator.steam, Reheater.flangeA1) annotation(
    Line(points = {{-18, 47}, {-18, 46}, {-4, 46}, {-4, 51}, {4.6, 51}}, color = {0, 0, 255}));
  connect(FlowSplit1.out1, Reheater.flangeA) annotation(
    Line(points = {{-122, 45}, {-120, 45}, {-120, 46}, {-116, 46}, {-116, 76}, {15, 76}, {15, 61.14}}, color = {0, 0, 255}));
  connect(Reheater.flangeB, ReheaterBleedValve.inlet) annotation(
    Line(points = {{15, 40.6}, {15, 2}}, color = {0, 0, 255}));
  connect(ReheaterBleedValve.cmd, const2.y) annotation(
    Line(points = {{20.6, -5}, {27.7, -5}}, color = {0, 0, 127}));
  connect(LPTurbine1.outlet, FlowSplit3.in1) annotation(
    Line(points = {{66, 26}, {68, 26}, {68, 44}, {74.4, 44}}, color = {0, 0, 255}));
  connect(FlowSplit3.out1, LPTurbine2.inlet) annotation(
    Line(points = {{81.6, 46.4}, {104, 46.4}, {104, 26}}, color = {0, 0, 255}));
  connect(LPTurbine1.shaft_b, LPTurbine2.shaft_a) annotation(
    Line(points = {{64.4, 18}, {105.4, 18}}, color = {0, 0, 0}));
  connect(FlowSplit3.out2, LPTurbine1BleedValve.inlet) annotation(
    Line(points = {{81.6, 41.6}, {81.6, 22.8}, {87, 22.8}, {87, 2}}, color = {0, 0, 255}));
  connect(Reheater.flangeB1, LPTurbine1.inlet) annotation(
    Line(points = {{25.14, 51}, {40, 51}, {40, 26}, {50, 26}}, color = {0, 0, 255}));
  connect(HPT.shaft_b, LPTurbine1.shaft_a) annotation(
    Line(points = {{-73.96, 20}, {-12, 20}, {-12, 18}, {51.4, 18}}, color = {0, 0, 0}));
  connect(LPTurbine2.shaft_b, PowerSensor.flange_a) annotation(
    Line(points = {{118.4, 18}, {142, 18}}, color = {0, 0, 0}));
  connect(LPTurbine1BleedValve.cmd, const3.y) annotation(
    Line(points = {{92.6, -5}, {97.7, -5}}, color = {0, 0, 127}));
  connect(FlowJoin3.out, LPFWH.flangeA) annotation(
    Line(points = {{82, -45.6}, {81, -45.6}, {81, -65.74}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB, MixBleedValve.inlet) annotation(
    Line(points = {{-36, -92.6}, {-36, -116}, {10, -116}}, color = {0, 0, 255}));
  connect(HPTBleedValve.outlet, FlowJoin1.in1) annotation(
    Line(points = {{-52, -4}, {-48, -4}, {-48, -20}, {-30.4, -20}, {-30.4, -24.4}}, color = {0, 0, 255}));
  connect(LPTurbine1BleedValve.outlet, FlowJoin3.in2) annotation(
    Line(points = {{87, -12}, {87, -24}, {84.4, -24}, {84.4, -38.4}}, color = {0, 0, 255}));
  connect(MixBleedValve.cmd, const4.y) annotation(
    Line(points = {{16, -111.2}, {16, -110}, {17, -110}, {17, -106.3}}, color = {0, 0, 127}));
  connect(MoistureSeparator.drain, FlowJoin1.in2) annotation(
    Line(points = {{-26, 40}, {-26, 6}, {-25.6, 6}, {-25.6, -24.4}}, color = {0, 0, 255}));
  connect(MixBleedValve.outlet, FlowJoin3.in1) annotation(
    Line(points = {{22, -116}, {38, -116}, {38, -22}, {79.6, -22}, {79.6, -38.4}}, color = {0, 0, 255}));
  connect(LPTurbine2.outlet, FlowJoin4.in1) annotation(
    Line(points = {{120, 26}, {128, 26}, {128, 20}, {131.6, 20}, {131.6, -16.4}}, color = {0, 0, 255}));
  connect(FlowJoin4.out, Condenser.steamIn) annotation(
    Line(points = {{134, -23.6}, {134, -40}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB, LPBleedValve.inlet) annotation(
    Line(points = {{81, -92.6}, {81, -116}, {124, -116}}, color = {0, 0, 255}));
  connect(LPBleedValve.outlet, FlowJoin4.in2) annotation(
    Line(points = {{136, -116}, {174, -116}, {174, 2}, {136.4, 2}, {136.4, -16.4}}, color = {0, 0, 255}));
  connect(LPBleedValve.cmd, const5.y) annotation(
    Line(points = {{130, -111.2}, {130, -107.75}, {129, -107.75}, {129, -104.3}}, color = {0, 0, 127}));
  connect(LPFWH.flangeB1, deaerator.inlet[1]) annotation(
    Line(points = {{67.74, -79}, {52, -79}, {52, -38}, {19, -38}, {19, -51.25}}, color = {0, 0, 255}));
  connect(ReheaterBleedValve.outlet, FlowJoin2.in2) annotation(
    Line(points = {{15, -12}, {15, -26}, {-13.6, -26}, {-13.6, -44.4}}, color = {0, 0, 255}));
  connect(FlowJoin1.out, FlowJoin2.in1) annotation(
    Line(points = {{-28, -31.6}, {-28, -36}, {-18.4, -36}, {-18.4, -44.4}}, color = {0, 0, 255}));
  connect(FlowJoin2.out, HPFWH.flangeA) annotation(
    Line(points = {{-16, -51.6}, {-16, -54}, {-36, -54}, {-36, -65.74}}, color = {0, 0, 255}));
  connect(PowerSensor.power, Load.referencePower) annotation(
    Line(points = {{143.2, 24.6}, {143.2, 30}, {212, 30}, {212, 0}, {201.3, 0}}, color = {0, 0, 127}));
  connect(T_LPTurbine1_out.flange, FlowSplit3.in1) annotation(
    Line(points = {{60, 41.6}, {60, 36}, {68, 36}, {68, 44}, {74.4, 44}}, color = {0, 0, 255}));
  connect(T_LPTurbine2_out.flange, FlowJoin4.in1) annotation(
    Line(points = {{126, 33.6}, {126, 26}, {128, 26}, {128, 20}, {131.6, 20}, {131.6, -16.4}}, color = {0, 0, 255}));
  connect(T_lpfwh_shell_side_in.flange, LPFWH.flangeA) annotation(
    Line(points = {{92, -54.4}, {88, -54.4}, {88, -56}, {81, -56}, {81, -65.74}}, color = {0, 0, 255}));
  connect(T_lpfwh_shell_side_out.flange, LPBleedValve.inlet) annotation(
    Line(points = {{104, -108.4}, {104, -116}, {124, -116}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB1, T_deaerator_in.flange) annotation(
    Line(points = {{67.74, -79}, {52, -79}, {52, -38}, {21, -38}, {21, -46}, {14, -46}, {14, -40.4}, {12, -40.4}}, color = {0, 0, 255}));
  connect(HPT.inlet, SteamValve.outlet) annotation(
    Line(points = {{-89.8, 29.6}, {-96.9, 29.6}, {-96.9, 26}, {-102, 26}}, color = {0, 0, 255}));
  connect(FlowSplit1.out2, SteamValve.inlet) annotation(
    Line(points = {{-122, 41}, {-122, 26}, {-114, 26}}, color = {0, 0, 255}));
  connect(SteamValve.cmd, const6.y) annotation(
    Line(points = {{-108, 30.8}, {-106, 30.8}, {-106, 41}, {-104.3, 41}}, color = {0, 0, 127}));
  connect(CNDpump.outfl, LPFWH.flangeA1) annotation(
    Line(points = {{109.2, -78.4}, {102, -78.4}, {102, -79}, {94.6, -79}}, color = {0, 0, 255}));
  connect(Condenser.waterOut, CNDpump.infl) annotation(
    Line(points = {{134, -60}, {134, -82.4}, {120.4, -82.4}}, color = {0, 0, 255}));
  connect(FWpump.outfl, HPFWH.flangeA1) annotation(
    Line(points = {{-6.8, -78.4}, {-16, -78.4}, {-16, -79}, {-21.6, -79}}, color = {0, 0, 255}));
  connect(deaerator.outlet[1], FWpump.infl) annotation(
    Line(points = {{19, -69.75}, {19, -82.4}, {4.4, -82.4}}, color = {0, 0, 255}));
  connect(T_deaerator_out.flange, FWpump.infl) annotation(
    Line(points = {{26, -84.4}, {26, -88}, {16, -88}, {16, -82.4}, {4.4, -82.4}}, color = {0, 0, 255}));
  connect(FlowSplit1.in1, BoP_inlet) annotation(
    Line(points = {{-128, 43}, {-193, 43}}, color = {0, 0, 255}));
  connect(BoP_inlet, BoP_inlet) annotation(
    Line(points = {{-193, 43}, {-193, 43}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB1, BoP_outlet) annotation(
    Line(points = {{-50.04, -79}, {-153, -79}}, color = {0, 0, 255}));
  connect(T_FW.flange, BoP_outlet) annotation(
    Line(points = {{-82, -72.4}, {-82, -79}, {-153, -79}}, color = {0, 0, 255}));
  annotation(
    Icon(graphics = {Rectangle(origin = {-1, -10}, lineColor = {255, 85, 0}, fillColor = {213, 213, 213}, fillPattern = FillPattern.Solid, lineThickness = 2, extent = {{-89, 50}, {89, -50}}), Text(origin = {0, -4}, textColor = {255, 85, 0}, extent = {{-134, 22}, {134, -22}}, textString = "BoP")}));
end BoP_WithPumps;
