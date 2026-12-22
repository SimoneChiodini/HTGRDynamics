within HTGRDynamics.BalanceOfPlant;

model BoP_StandAlone_WithPumps
  ThermoPower.Water.SourceMassFlow Source_Steam(w0 = 77, p0(displayUnit = "MPa") = 16700000, use_T = true, T(displayUnit = "K") = 839.15, redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-182, 50}, extent = {{-10, -10}, {10, 10}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.SteamTurbine_variableEta HPT(PRstart = 166/26.5, eta_mech = 0.98, redeclare package Medium = ThermoPower.Water.StandardWater, pin(displayUnit = "bar", start = 16100000), eta_iso_nom = 0.87255, wnom = 59.29, pnom(displayUnit = "bar") = 16100000, Kt = 0.002203894825) annotation(
    Placement(transformation(origin = {-117, 18}, extent = {{-11, -12}, {11, 12}})));
  Modelica.Mechanics.Rotational.Sensors.PowerSensor PowerSensor annotation(
    Placement(transformation(origin = {112, 16}, extent = {{6, -6}, {-6, 6}}, rotation = -180)));
  ThermoPower.Electrical.Generator ElectricalGenerator(Pnom(displayUnit = "MW") = 70000000, referenceGenerator = true) annotation(
    Placement(transformation(origin = {136, 16}, extent = {{-10, -10}, {10, 10}})));
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{214, 82}, {234, 102}})));
  ThermoPower.Water.ValveLin SteamValve(Kv = 59.29/5e5) annotation(
    Placement(transformation(extent = {{-150, 18}, {-138, 30}})));
  //parameter Real Kt1(fixed = false, start = 0.1);
  //parameter Real Kt2(fixed = false, start = 0.1);
  //parameter Real Kt3(fixed = false, start = 0.1);
  //parameter Real hshell(fixed = false, start = 1000);
  ThermoPower.Electrical.Load Load(Pnom(displayUnit = "MW") = 70000000, usePowerInput = true) annotation(
    Placement(transformation(extent = {{172, -12}, {152, 8}})));
  ThermoPower.Water.FlowSplit FlowSplit2(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-91, 35}, extent = {{-5, -5}, {5, 5}})));
  ThermoPower.Water.ValveLin HPTBleedValve(Kv = 7.30/1e5) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 270, origin = {-88, 0})));
  Modelica.Blocks.Sources.Constant const1(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-69, -1})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.MoistureSeparator MoistureSeparator(redeclare package Medium = ThermoPower.Water.StandardWater, min_nom = 52.77) annotation(
    Placement(transformation(origin = {-62, 45}, extent = {{-8, -7}, {8, 7}})));
  ThermoPower.Water.FlowSplit FlowSplit1(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-161, 41}, extent = {{-5, -5}, {5, 5}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP Reheater(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 12778, Np = 2, L = 14, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 31855000, pt_nom(displayUnit = "bar") = 2650000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 31.89197, hshell = 20000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB, redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ps_nom(displayUnit = "bar") = 16700000, ms_nom = 17.7, mt_nom = 51.99, hsi_nom(displayUnit = "kJ/kg") = 3476500, hso_nom(displayUnit = "kJ/kg") = 1677800, hti_nom(displayUnit = "kJ/kg") = 2802500, hto_nom(displayUnit = "kJ/kg") = 3444740) annotation(
    Placement(transformation(origin = {-21, 49}, extent = {{13, -13}, {-13, 13}})));
  ThermoPower.Water.ValveLin ReheaterBleedValve(Kv = 17.7/(167e5 - 25.5e5)) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {-21, -7})));
  Modelica.Blocks.Sources.Constant const2(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-5, -7})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine1(PRstart = 26.5/3, wnom = 51.99, pnom = 2650000, eta_iso_nom = 0.880655, Kt = 0.011462351, pin(start = 2650000)) annotation(
    Placement(transformation(extent = {{12, 6}, {32, 26}})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine2(PRstart = 30, wnom = 49.04, pnom = 300000, eta_iso_nom = 0.834375, Kt = 0.07688989, pin(start = 300000)) annotation(
    Placement(transformation(extent = {{66, 6}, {86, 26}})));
  ThermoPower.Water.FlowSplit FlowSplit3 annotation(
    Placement(transformation(extent = {{36, 36}, {48, 48}})));
  ThermoPower.Water.ValveLin LPTurbine1BleedValve(Kv = 2.95/5e4) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {51, -7})));
  ThermoPower.Examples.RankineCycle.Models.PrescribedPressureCondenser Condenser(p(displayUnit = "bar") = 10000, Vtot = 100, initOpt = ThermoPower.Choices.Init.Options.fixedState) annotation(
    Placement(transformation(extent = {{88, -62}, {108, -42}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP LPFWH(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 593, Np = 2, L = 9.53, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 16390000, ps_nom(displayUnit = "bar") = 250000, pt_nom(displayUnit = "bar") = 247000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 1743.5, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ms_nom = 27.95, mt_nom = 77, hsi_nom(displayUnit = "kJ/kg") = 1146800, hso_nom(displayUnit = "kJ/kg") = 556500, hti_nom(displayUnit = "kJ/kg") = 332400, hto_nom(displayUnit = "kJ/kg") = 545260) annotation(
    Placement(transformation(origin = {45, -81}, extent = {{-17, -17}, {17, 17}})));
  Modelica.Blocks.Sources.Constant const3(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {65, -7})));
  ThermoPower.Water.FlowJoin FlowJoin3 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {46, -44})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP HPFWH(Nt = 831, Np = 2, L = 5.93, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom = 26540000, ms_nom = 25, mt_nom = 77, ps_nom = 2550000, pt_nom = 16700000, hsi_nom(displayUnit = "kJ/kg") = 1860430, hso_nom(displayUnit = "kJ/kg") = 891820, hti_nom(displayUnit = "kJ/kg") = 567390, hto_nom(displayUnit = "kJ/kg") = 912070, dpt_nom = 54600, Cf_t = 1434.8381, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter) annotation(
    Placement(transformation(extent = {{-90, -98}, {-54, -64}})));
  ThermoPower.Water.ValveLin MixBleedValve(Kv(displayUnit = "(kg/s)/Pa") = 25/23e5, w(start = 24.94)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 0, origin = {-20, -118})));
  ThermoPower.Water.SinkPressure sinkPressure1(p0 = 16700000) annotation(
    Placement(transformation(extent = {{-9, -9}, {9, 9}}, rotation = 180, origin = {-135, -81})));
  ThermoPower.Water.FlowJoin FlowJoin1 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {-64, -30})));
  Modelica.Blocks.Sources.Constant const4(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {-19, -105})));
  ThermoPower.Water.FlowJoin FlowJoin2 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {-52, -50})));
  ThermoPower.Water.SensT1 T_FW annotation(
    Placement(transformation(extent = {{-114, -80}, {-102, -68}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.FWtank_vectPorts deaerator(N_in = 1, N_out = 1, V = 100, initOpt = ThermoPower.Choices.Init.Options.steadyState, FixedInitPressure = false, pstart = 247000, hout_start = 545.26e3, dp_nom = 40000) annotation(
    Placement(transformation(extent = {{-34, -81}, {0, -44}})));
  ThermoPower.Water.FlowJoin FlowJoin4 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {98, -22})));
  ThermoPower.Water.ValveLin LPBleedValve(Kv(displayUnit = "(kg/s)/Pa") = 27.95/(2.5e5 - 0.1e5), w(start = 27.92)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 0, origin = {94, -118})));
  Modelica.Blocks.Sources.Constant const5(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {93, -103})));
  ThermoPower.Water.SensT1 T_LPTurbine1_out annotation(
    Placement(transformation(extent = {{18, 36}, {30, 48}})));
  ThermoPower.Water.SensT1 T_LPTurbine2_out annotation(
    Placement(transformation(extent = {{84, 28}, {96, 40}})));
  ThermoPower.Water.SensT1 T_lpfwh_shell_side_in annotation(
    Placement(transformation(extent = {{50, -60}, {62, -48}})));
  ThermoPower.Water.SensT1 T_lpfwh_shell_side_out annotation(
    Placement(transformation(extent = {{62, -114}, {74, -102}})));
  ThermoPower.Water.SensT1 T_deaerator_in annotation(
    Placement(transformation(extent = {{-30, -46}, {-18, -34}})));
  ThermoPower.Water.SensT1 T_deaerator_out annotation(
    Placement(transformation(extent = {{-16, -90}, {-4, -78}})));
  Modelica.Blocks.Sources.Constant const6(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-137, 39})));
  ThermoPower.Water.Pump CNDpump(redeclare function flowCharacteristic = ThermoPower.Functions.PumpCharacteristics.quadraticFlow(q_nom = {0, 0.077794, 0.138590}, head_nom = {37.2931, 25.5432, 0}), rho0(displayUnit = "kg/m3") = 989.79, n0 = 1500, hstart = 191812.3, noInitialPressure = false, w0 = 77, dp0 = 248025.4, n_const = 1569, use_in_n = false, dp(start = 248025.4), outfl(p(start = 258020), m_flow(start = -77), h_outflow(start = 191812.3)), infl(p(start = 10000), m_flow(start = 77), h_outflow(start = 191812.3))) annotation(
    Placement(transformation(extent = {{86, -94}, {70, -78}})));
  ThermoPower.Water.Pump FWpump(redeclare function flowCharacteristic = ThermoPower.Functions.PumpCharacteristics.quadraticFlow(q_nom = {0, 0.082037, 0.146153}, head_nom = {2616.78, 1792.31, 0}), rho0(displayUnit = "kg/m3") = 938.6, n0 = 1500, hstart = 530095, noInitialPressure = false, w0 = 77, dp0 = 16503011, n_const = 1500, use_in_n = false, dp(start = 16503011), outfl(p(start = 16710011), m_flow(start = -77), h_outflow(start = 530095)), infl(p(start = 207000), m_flow(start = 77), h_outflow(start = 530095))) annotation(
    Placement(transformation(extent = {{-30, -94}, {-46, -78}})));
equation
  connect(PowerSensor.flange_b, ElectricalGenerator.shaft) annotation(
    Line(points = {{118, 16}, {127.4, 16}}));
  connect(ElectricalGenerator.port, Load.port) annotation(
    Line(points = {{144.6, 16}, {162, 16}, {162, 6.6}}, color = {0, 0, 255}, thickness = 0.5));
  connect(FlowSplit2.in1, HPT.outlet) annotation(
    Line(points = {{-94, 35}, {-98, 35}, {-98, 27.6}, {-108.2, 27.6}}, color = {0, 0, 255}));
  connect(FlowSplit2.out2, HPTBleedValve.inlet) annotation(
    Line(points = {{-88, 33}, {-88, 6}}, color = {0, 0, 255}));
  connect(HPTBleedValve.cmd, const1.y) annotation(
    Line(points = {{-83.2, 0}, {-78, 0}, {-78, -1}, {-72.3, -1}}, color = {0, 0, 127}));
  connect(FlowSplit2.out1, MoistureSeparator.inlet) annotation(
    Line(points = {{-88, 37}, {-88, 45}, {-70, 45}}, color = {0, 0, 255}));
  connect(Source_Steam.flange, FlowSplit1.in1) annotation(
    Line(points = {{-172, 50}, {-164, 50}, {-164, 41}}, color = {0, 0, 255}));
  connect(MoistureSeparator.steam, Reheater.flangeA1) annotation(
    Line(points = {{-54, 45}, {-54, 44}, {-40, 44}, {-40, 49}, {-31.4, 49}}, color = {0, 0, 255}));
  connect(FlowSplit1.out1, Reheater.flangeA) annotation(
    Line(points = {{-158, 43}, {-156, 43}, {-156, 44}, {-152, 44}, {-152, 74}, {-21, 74}, {-21, 59.14}}, color = {0, 0, 255}));
  connect(Reheater.flangeB, ReheaterBleedValve.inlet) annotation(
    Line(points = {{-21, 38.6}, {-21, 2.66454e-15}}, color = {0, 0, 255}));
  connect(ReheaterBleedValve.cmd, const2.y) annotation(
    Line(points = {{-15.4, -7}, {-8.3, -7}}, color = {0, 0, 127}));
  connect(LPTurbine1.outlet, FlowSplit3.in1) annotation(
    Line(points = {{30, 24}, {32, 24}, {32, 42}, {38.4, 42}}, color = {0, 0, 255}));
  connect(FlowSplit3.out1, LPTurbine2.inlet) annotation(
    Line(points = {{45.6, 44.4}, {68, 44.4}, {68, 24}}, color = {0, 0, 255}));
  connect(LPTurbine1.shaft_b, LPTurbine2.shaft_a) annotation(
    Line(points = {{28.4, 16}, {69.4, 16}}, color = {0, 0, 0}));
  connect(FlowSplit3.out2, LPTurbine1BleedValve.inlet) annotation(
    Line(points = {{45.6, 39.6}, {45.6, 20.8}, {51, 20.8}, {51, 2.66454e-15}}, color = {0, 0, 255}));
  connect(Reheater.flangeB1, LPTurbine1.inlet) annotation(
    Line(points = {{-10.86, 49}, {4, 49}, {4, 24}, {14, 24}}, color = {0, 0, 255}));
  connect(HPT.shaft_b, LPTurbine1.shaft_a) annotation(
    Line(points = {{-109.96, 18}, {-48, 18}, {-48, 16}, {15.4, 16}}, color = {0, 0, 0}));
  connect(LPTurbine2.shaft_b, PowerSensor.flange_a) annotation(
    Line(points = {{82.4, 16}, {106, 16}}, color = {0, 0, 0}));
  connect(LPTurbine1BleedValve.cmd, const3.y) annotation(
    Line(points = {{56.6, -7}, {61.7, -7}}, color = {0, 0, 127}));
  connect(FlowJoin3.out, LPFWH.flangeA) annotation(
    Line(points = {{46, -47.6}, {45, -47.6}, {45, -67.74}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB, MixBleedValve.inlet) annotation(
    Line(points = {{-72, -94.6}, {-72, -118}, {-26, -118}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB1, sinkPressure1.flange) annotation(
    Line(points = {{-86.04, -81}, {-126, -81}}, color = {0, 0, 255}));
  connect(HPTBleedValve.outlet, FlowJoin1.in1) annotation(
    Line(points = {{-88, -6}, {-84, -6}, {-84, -22}, {-66.4, -22}, {-66.4, -26.4}}, color = {0, 0, 255}));
  connect(LPTurbine1BleedValve.outlet, FlowJoin3.in2) annotation(
    Line(points = {{51, -14}, {51, -26}, {48.4, -26}, {48.4, -40.4}}, color = {0, 0, 255}));
  connect(MixBleedValve.cmd, const4.y) annotation(
    Line(points = {{-20, -113.2}, {-20, -112}, {-19, -112}, {-19, -108.3}}, color = {0, 0, 127}));
  connect(MoistureSeparator.drain, FlowJoin1.in2) annotation(
    Line(points = {{-62, 38}, {-62, 4}, {-61.6, 4}, {-61.6, -26.4}}, color = {0, 0, 255}));
  connect(T_FW.flange, sinkPressure1.flange) annotation(
    Line(points = {{-108, -76.4}, {-108, -81}, {-126, -81}}, color = {0, 0, 255}));
  connect(MixBleedValve.outlet, FlowJoin3.in1) annotation(
    Line(points = {{-14, -118}, {2, -118}, {2, -24}, {43.6, -24}, {43.6, -40.4}}, color = {0, 0, 255}));
  connect(LPTurbine2.outlet, FlowJoin4.in1) annotation(
    Line(points = {{84, 24}, {92, 24}, {92, 18}, {95.6, 18}, {95.6, -18.4}}, color = {0, 0, 255}));
  connect(FlowJoin4.out, Condenser.steamIn) annotation(
    Line(points = {{98, -25.6}, {98, -42}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB, LPBleedValve.inlet) annotation(
    Line(points = {{45, -94.6}, {45, -118}, {88, -118}}, color = {0, 0, 255}));
  connect(LPBleedValve.outlet, FlowJoin4.in2) annotation(
    Line(points = {{100, -118}, {138, -118}, {138, 0}, {100.4, 0}, {100.4, -18.4}}, color = {0, 0, 255}));
  connect(LPBleedValve.cmd, const5.y) annotation(
    Line(points = {{94, -113.2}, {94, -109.75}, {93, -109.75}, {93, -106.3}}, color = {0, 0, 127}));
  connect(LPFWH.flangeB1, deaerator.inlet[1]) annotation(
    Line(points = {{31.74, -81}, {16, -81}, {16, -40}, {-17, -40}, {-17, -53.25}}, color = {0, 0, 255}));
  connect(ReheaterBleedValve.outlet, FlowJoin2.in2) annotation(
    Line(points = {{-21, -14}, {-21, -28}, {-49.6, -28}, {-49.6, -46.4}}, color = {0, 0, 255}));
  connect(FlowJoin1.out, FlowJoin2.in1) annotation(
    Line(points = {{-64, -33.6}, {-64, -38}, {-54.4, -38}, {-54.4, -46.4}}, color = {0, 0, 255}));
  connect(FlowJoin2.out, HPFWH.flangeA) annotation(
    Line(points = {{-52, -53.6}, {-52, -56}, {-72, -56}, {-72, -67.74}}, color = {0, 0, 255}));
  connect(PowerSensor.power, Load.referencePower) annotation(
    Line(points = {{107.2, 22.6}, {107.2, 28}, {176, 28}, {176, -2}, {165.3, -2}}, color = {0, 0, 127}));
  connect(T_LPTurbine1_out.flange, FlowSplit3.in1) annotation(
    Line(points = {{24, 39.6}, {24, 34}, {32, 34}, {32, 42}, {38.4, 42}}, color = {0, 0, 255}));
  connect(T_LPTurbine2_out.flange, FlowJoin4.in1) annotation(
    Line(points = {{90, 31.6}, {90, 24}, {92, 24}, {92, 18}, {95.6, 18}, {95.6, -18.4}}, color = {0, 0, 255}));
  connect(T_lpfwh_shell_side_in.flange, LPFWH.flangeA) annotation(
    Line(points = {{56, -56.4}, {52, -56.4}, {52, -58}, {45, -58}, {45, -67.74}}, color = {0, 0, 255}));
  connect(T_lpfwh_shell_side_out.flange, LPBleedValve.inlet) annotation(
    Line(points = {{68, -110.4}, {68, -118}, {88, -118}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB1, T_deaerator_in.flange) annotation(
    Line(points = {{31.74, -81}, {16, -81}, {16, -40}, {-15, -40}, {-15, -48}, {-22, -48}, {-22, -42.4}, {-24, -42.4}}, color = {0, 0, 255}));
  connect(HPT.inlet, SteamValve.outlet) annotation(
    Line(points = {{-125.8, 27.6}, {-132.9, 27.6}, {-132.9, 24}, {-138, 24}}, color = {0, 0, 255}));
  connect(FlowSplit1.out2, SteamValve.inlet) annotation(
    Line(points = {{-158, 39}, {-158, 24}, {-150, 24}}, color = {0, 0, 255}));
  connect(SteamValve.cmd, const6.y) annotation(
    Line(points = {{-144, 28.8}, {-142, 28.8}, {-142, 39}, {-140.3, 39}}, color = {0, 0, 127}));
  connect(CNDpump.outfl, LPFWH.flangeA1) annotation(
    Line(points = {{73.2, -80.4}, {66, -80.4}, {66, -81}, {58.6, -81}}, color = {0, 0, 255}));
  connect(Condenser.waterOut, CNDpump.infl) annotation(
    Line(points = {{98, -62}, {98, -84.4}, {84.4, -84.4}}, color = {0, 0, 255}));
  connect(FWpump.outfl, HPFWH.flangeA1) annotation(
    Line(points = {{-42.8, -80.4}, {-52, -80.4}, {-52, -81}, {-57.6, -81}}, color = {0, 0, 255}));
  connect(deaerator.outlet[1], FWpump.infl) annotation(
    Line(points = {{-17, -71.75}, {-17, -84.4}, {-31.6, -84.4}}, color = {0, 0, 255}));
  connect(T_deaerator_out.flange, FWpump.infl) annotation(
    Line(points = {{-10, -86.4}, {-10, -90}, {-20, -90}, {-20, -84.4}, {-31.6, -84.4}}, color = {0, 0, 255}));
end BoP_StandAlone_WithPumps;
