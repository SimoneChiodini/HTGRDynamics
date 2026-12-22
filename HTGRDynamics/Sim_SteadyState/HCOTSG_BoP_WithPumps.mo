within HTGRDynamics.Sim_SteadyState;

model HCOTSG_BoP_WithPumps
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{148, 106}, {168, 126}})));
  //parameter Real Kt1(fixed = false, start = 0.1);
  //parameter Real Kt2(fixed = false, start = 0.1);
  //parameter Real Kt3(fixed = false, start = 0.1);
  //parameter Real hshell(fixed = false, start = 1000);
  HTGRDynamics.SteamGenerator.HCOTSG hcotsg(SecondarySide(pstart = 16000000, hstartin(displayUnit = "kJ/kg") = 1000000, hstartout(displayUnit = "kJ/kg") = 3450000)) annotation(
    Placement(transformation(extent = {{-170, -46}, {-76, 48}})));
  ThermoPower.Gas.SourceMassFlow sourceMassFlow(redeclare package Medium = NRGcollection.Media.Gas.Helium, T = 1023.15, p0 = 6000000, w0 = 80, use_in_w0 = false) annotation(
    Placement(visible = true, transformation(origin = {-188, 66}, extent = {{-10, -10}, {10, 10}}, rotation = 0)));
  ThermoPower.Gas.SinkPressure sinkPressure(redeclare package Medium = NRGcollection.Media.Gas.Helium, p0 = 6000000, T = 555.79) annotation(
    Placement(visible = true, transformation(origin = {-184, -74}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.SteamTurbine_variableEta HPT(PRstart = 166/26.5, eta_mech = 0.98, redeclare package Medium = ThermoPower.Water.StandardWater, pin(displayUnit = "bar", start = 16100000), eta_iso_nom = 0.87255, wnom = 59.29, pnom(displayUnit = "bar") = 16100000, Kt = 0.002203894825) annotation(
    Placement(transformation(origin = {-23, 50}, extent = {{-11, -12}, {11, 12}})));
  Modelica.Mechanics.Rotational.Sensors.PowerSensor PowerSensor annotation(
    Placement(transformation(origin = {206, 48}, extent = {{6, -6}, {-6, 6}}, rotation = -180)));
  ThermoPower.Electrical.Generator ElectricalGenerator(Pnom(displayUnit = "MW") = 70000000, referenceGenerator = true) annotation(
    Placement(transformation(origin = {230, 48}, extent = {{-10, -10}, {10, 10}})));
  ThermoPower.Water.ValveLin SteamValve(Kv = 59.29/5e5) annotation(
    Placement(transformation(extent = {{-56, 50}, {-44, 62}})));
  ThermoPower.Electrical.Load Load(Pnom(displayUnit = "MW") = 70000000, usePowerInput = true) annotation(
    Placement(transformation(extent = {{266, 20}, {246, 40}})));
  ThermoPower.Water.FlowSplit FlowSplit2(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {3, 67}, extent = {{-5, -5}, {5, 5}})));
  ThermoPower.Water.ValveLin HPTBleedValve(Kv = 7.30/1e5) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 270, origin = {6, 32})));
  Modelica.Blocks.Sources.Constant const1(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {25, 31})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.MoistureSeparator MoistureSeparator(redeclare package Medium = ThermoPower.Water.StandardWater, min_nom = 52.77) annotation(
    Placement(transformation(origin = {32, 77}, extent = {{-8, -7}, {8, 7}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP Reheater(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 12778, Np = 2, L = 14, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 31855000, pt_nom(displayUnit = "bar") = 2650000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 31.89197, hshell = 20000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB, redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ps_nom(displayUnit = "bar") = 16700000, ms_nom = 17.7, mt_nom = 51.99, hsi_nom(displayUnit = "kJ/kg") = 3476500, hso_nom(displayUnit = "kJ/kg") = 1677800, hti_nom(displayUnit = "kJ/kg") = 2802500, hto_nom(displayUnit = "kJ/kg") = 3444740) annotation(
    Placement(transformation(origin = {73, 81}, extent = {{13, -13}, {-13, 13}})));
  ThermoPower.Water.ValveLin ReheaterBleedValve(Kv = 17.7/(167e5 - 25.5e5)) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {73, 25})));
  Modelica.Blocks.Sources.Constant const2(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {89, 25})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine1(PRstart = 26.5/3, wnom = 51.99, pnom = 2650000, eta_iso_nom = 0.880655, Kt = 0.011462351, pin(start = 2650000)) annotation(
    Placement(transformation(extent = {{106, 38}, {126, 58}})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine2(PRstart = 30, wnom = 49.04, pnom = 300000, eta_iso_nom = 0.834375, Kt = 0.07688989, pin(start = 300000)) annotation(
    Placement(transformation(extent = {{160, 38}, {180, 58}})));
  ThermoPower.Water.FlowSplit FlowSplit3 annotation(
    Placement(transformation(extent = {{130, 68}, {142, 80}})));
  ThermoPower.Water.ValveLin LPTurbine1BleedValve(Kv = 2.95/5e4) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {145, 25})));
  ThermoPower.Examples.RankineCycle.Models.PrescribedPressureCondenser Condenser(p(displayUnit = "bar") = 10000, Vtot = 100, initOpt = ThermoPower.Choices.Init.Options.fixedState) annotation(
    Placement(transformation(extent = {{182, -30}, {202, -10}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP LPFWH(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 593, Np = 2, L = 9.53, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 16390000, ps_nom(displayUnit = "bar") = 250000, pt_nom(displayUnit = "bar") = 247000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 1743.5, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ms_nom = 27.95, mt_nom = 77, hsi_nom(displayUnit = "kJ/kg") = 1146800, hso_nom(displayUnit = "kJ/kg") = 556500, hti_nom(displayUnit = "kJ/kg") = 332400, hto_nom(displayUnit = "kJ/kg") = 545260) annotation(
    Placement(transformation(origin = {139, -49}, extent = {{-17, -17}, {17, 17}})));
  Modelica.Blocks.Sources.Constant const3(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {159, 25})));
  ThermoPower.Water.FlowJoin FlowJoin3 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {140, -12})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP HPFWH(Nt = 831, Np = 2, L = 5.93, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom = 26540000, ms_nom = 25, mt_nom = 77, ps_nom = 2550000, pt_nom = 16700000, hsi_nom(displayUnit = "kJ/kg") = 1860430, hso_nom(displayUnit = "kJ/kg") = 891820, hti_nom(displayUnit = "kJ/kg") = 567390, hto_nom(displayUnit = "kJ/kg") = 912070, dpt_nom = 54600, Cf_t = 1434.8381, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter) annotation(
    Placement(transformation(extent = {{4, -66}, {40, -32}})));
  ThermoPower.Water.ValveLin MixBleedValve(Kv(displayUnit = "(kg/s)/Pa") = 25/23e5, w(start = 24.94)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 0, origin = {74, -86})));
  ThermoPower.Water.FlowJoin FlowJoin1 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {30, 2})));
  Modelica.Blocks.Sources.Constant const4(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {75, -73})));
  ThermoPower.Water.FlowJoin FlowJoin2 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {42, -18})));
  ThermoPower.Water.SensT1 T_FW annotation(
    Placement(transformation(extent = {{-42, -42}, {-30, -30}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.FWtank_vectPorts deaerator(N_in = 1, N_out = 1, V = 100, initOpt = ThermoPower.Choices.Init.Options.steadyState, FixedInitPressure = false, pstart = 247000, hout_start = 545.26e3, dp_nom = 40000) annotation(
    Placement(transformation(extent = {{60, -49}, {94, -12}})));
  ThermoPower.Water.FlowJoin FlowJoin4 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {192, 10})));
  ThermoPower.Water.ValveLin LPBleedValve(Kv(displayUnit = "(kg/s)/Pa") = 27.95/(2.5e5 - 0.1e5), w(start = 27.92)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 0, origin = {188, -86})));
  Modelica.Blocks.Sources.Constant const5(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {187, -71})));
  ThermoPower.Water.SensT1 T_LPTurbine1_out annotation(
    Placement(transformation(extent = {{112, 68}, {124, 80}})));
  ThermoPower.Water.SensT1 T_LPTurbine2_out annotation(
    Placement(transformation(extent = {{178, 60}, {190, 72}})));
  ThermoPower.Water.SensT1 T_lpfwh_shell_side_in annotation(
    Placement(transformation(extent = {{144, -28}, {156, -16}})));
  ThermoPower.Water.SensT1 T_lpfwh_shell_side_out annotation(
    Placement(transformation(extent = {{156, -82}, {168, -70}})));
  ThermoPower.Water.SensT1 T_deaerator_in annotation(
    Placement(transformation(extent = {{64, -14}, {76, -2}})));
  ThermoPower.Water.SensT1 T_deaerator_out annotation(
    Placement(transformation(extent = {{78, -58}, {90, -46}})));
  Modelica.Blocks.Sources.Constant const6(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-43, 71})));
  ThermoPower.Water.Pump CNDpump(redeclare function flowCharacteristic = ThermoPower.Functions.PumpCharacteristics.quadraticFlow(q_nom = {0, 0.077794, 0.138590}, head_nom = {37.2931, 25.5432, 0}), rho0(displayUnit = "kg/m3") = 989.79, n0 = 1500, hstart = 191812.3, noInitialPressure = false, w0 = 77, dp0 = 248025.4, n_const = 1569, use_in_n = false, dp(start = 248025.4), outfl(p(start = 258020), m_flow(start = -77), h_outflow(start = 191812.3)), infl(p(start = 10000), m_flow(start = 77), h_outflow(start = 191812.3))) annotation(
    Placement(transformation(extent = {{180, -62}, {164, -46}})));
  ThermoPower.Water.Pump FWpump(redeclare function flowCharacteristic = ThermoPower.Functions.PumpCharacteristics.quadraticFlow(q_nom = {0, 0.082037, 0.146153}, head_nom = {2616.78, 1792.31, 0}), rho0(displayUnit = "kg/m3") = 938.6, n0 = 1500, hstart = 530095, noInitialPressure = false, w0 = 77, dp0 = 16503011, n_const = 1500, use_in_n = false, dp(start = 16503011), outfl(p(start = 16710011), m_flow(start = -77), h_outflow(start = 530095)), infl(p(start = 207000), m_flow(start = 77), h_outflow(start = 530095))) annotation(
    Placement(transformation(extent = {{64, -62}, {48, -46}})));
  ThermoPower.Water.FlowSplit FlowSplit1(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-67, 73}, extent = {{-5, -5}, {5, 5}})));
equation
  connect(sourceMassFlow.flange, hcotsg.flangeA) annotation(
    Line(points = {{-178, 66}, {-156, 66}, {-156, 64}, {-141.8, 64}, {-141.8, 37.66}}, color = {159, 159, 223}));
  connect(hcotsg.flangeB, sinkPressure.flange) annotation(
    Line(points = {{-141.8, -36.6}, {-141.8, -74}, {-174, -74}}, color = {159, 159, 223}));
  connect(PowerSensor.flange_b, ElectricalGenerator.shaft) annotation(
    Line(points = {{212, 48}, {221.4, 48}}));
  connect(ElectricalGenerator.port, Load.port) annotation(
    Line(points = {{238.6, 48}, {256, 48}, {256, 38.6}}, color = {0, 0, 255}, thickness = 0.5));
  connect(FlowSplit2.in1, HPT.outlet) annotation(
    Line(points = {{0, 67}, {-4, 67}, {-4, 59.6}, {-14.2, 59.6}}, color = {0, 0, 255}));
  connect(FlowSplit2.out2, HPTBleedValve.inlet) annotation(
    Line(points = {{6, 65}, {6, 38}}, color = {0, 0, 255}));
  connect(HPTBleedValve.cmd, const1.y) annotation(
    Line(points = {{10.8, 32}, {16, 32}, {16, 31}, {21.7, 31}}, color = {0, 0, 127}));
  connect(FlowSplit2.out1, MoistureSeparator.inlet) annotation(
    Line(points = {{6, 69}, {6, 77}, {24, 77}}, color = {0, 0, 255}));
  connect(MoistureSeparator.steam, Reheater.flangeA1) annotation(
    Line(points = {{40, 77}, {40, 76}, {54, 76}, {54, 81}, {62.6, 81}}, color = {0, 0, 255}));
  connect(FlowSplit1.out1, Reheater.flangeA) annotation(
    Line(points = {{-64, 75}, {-62, 75}, {-62, 76}, {-58, 76}, {-58, 106}, {73, 106}, {73, 91.14}}, color = {0, 0, 255}));
  connect(Reheater.flangeB, ReheaterBleedValve.inlet) annotation(
    Line(points = {{73, 70.6}, {73, 32}}, color = {0, 0, 255}));
  connect(ReheaterBleedValve.cmd, const2.y) annotation(
    Line(points = {{78.6, 25}, {85.7, 25}}, color = {0, 0, 127}));
  connect(LPTurbine1.outlet, FlowSplit3.in1) annotation(
    Line(points = {{124, 56}, {126, 56}, {126, 74}, {132.4, 74}}, color = {0, 0, 255}));
  connect(FlowSplit3.out1, LPTurbine2.inlet) annotation(
    Line(points = {{139.6, 76.4}, {162, 76.4}, {162, 56}}, color = {0, 0, 255}));
  connect(LPTurbine1.shaft_b, LPTurbine2.shaft_a) annotation(
    Line(points = {{122.4, 48}, {163.4, 48}}, color = {0, 0, 0}));
  connect(FlowSplit3.out2, LPTurbine1BleedValve.inlet) annotation(
    Line(points = {{139.6, 71.6}, {139.6, 52.8}, {145, 52.8}, {145, 32}}, color = {0, 0, 255}));
  connect(Reheater.flangeB1, LPTurbine1.inlet) annotation(
    Line(points = {{83.14, 81}, {98, 81}, {98, 56}, {108, 56}}, color = {0, 0, 255}));
  connect(HPT.shaft_b, LPTurbine1.shaft_a) annotation(
    Line(points = {{-15.96, 50}, {46, 50}, {46, 48}, {109.4, 48}}, color = {0, 0, 0}));
  connect(LPTurbine2.shaft_b, PowerSensor.flange_a) annotation(
    Line(points = {{176.4, 48}, {200, 48}}, color = {0, 0, 0}));
  connect(LPTurbine1BleedValve.cmd, const3.y) annotation(
    Line(points = {{150.6, 25}, {155.7, 25}}, color = {0, 0, 127}));
  connect(FlowJoin3.out, LPFWH.flangeA) annotation(
    Line(points = {{140, -15.6}, {139, -15.6}, {139, -35.74}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB, MixBleedValve.inlet) annotation(
    Line(points = {{22, -62.6}, {22, -86}, {68, -86}}, color = {0, 0, 255}));
  connect(HPTBleedValve.outlet, FlowJoin1.in1) annotation(
    Line(points = {{6, 26}, {10, 26}, {10, 10}, {27.6, 10}, {27.6, 5.6}}, color = {0, 0, 255}));
  connect(LPTurbine1BleedValve.outlet, FlowJoin3.in2) annotation(
    Line(points = {{145, 18}, {145, 6}, {142.4, 6}, {142.4, -8.4}}, color = {0, 0, 255}));
  connect(MixBleedValve.cmd, const4.y) annotation(
    Line(points = {{74, -81.2}, {74, -80}, {75, -80}, {75, -76.3}}, color = {0, 0, 127}));
  connect(MoistureSeparator.drain, FlowJoin1.in2) annotation(
    Line(points = {{32, 70}, {32, 36}, {32.4, 36}, {32.4, 5.6}}, color = {0, 0, 255}));
  connect(MixBleedValve.outlet, FlowJoin3.in1) annotation(
    Line(points = {{80, -86}, {96, -86}, {96, 8}, {137.6, 8}, {137.6, -8.4}}, color = {0, 0, 255}));
  connect(LPTurbine2.outlet, FlowJoin4.in1) annotation(
    Line(points = {{178, 56}, {186, 56}, {186, 50}, {189.6, 50}, {189.6, 13.6}}, color = {0, 0, 255}));
  connect(FlowJoin4.out, Condenser.steamIn) annotation(
    Line(points = {{192, 6.4}, {192, -10}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB, LPBleedValve.inlet) annotation(
    Line(points = {{139, -62.6}, {139, -86}, {182, -86}}, color = {0, 0, 255}));
  connect(LPBleedValve.outlet, FlowJoin4.in2) annotation(
    Line(points = {{194, -86}, {232, -86}, {232, 32}, {194.4, 32}, {194.4, 13.6}}, color = {0, 0, 255}));
  connect(LPBleedValve.cmd, const5.y) annotation(
    Line(points = {{188, -81.2}, {188, -77.75}, {187, -77.75}, {187, -74.3}}, color = {0, 0, 127}));
  connect(LPFWH.flangeB1, deaerator.inlet[1]) annotation(
    Line(points = {{125.74, -49}, {110, -49}, {110, -8}, {77, -8}, {77, -21.25}}, color = {0, 0, 255}));
  connect(ReheaterBleedValve.outlet, FlowJoin2.in2) annotation(
    Line(points = {{73, 18}, {73, 4}, {44.4, 4}, {44.4, -14.4}}, color = {0, 0, 255}));
  connect(FlowJoin1.out, FlowJoin2.in1) annotation(
    Line(points = {{30, -1.6}, {30, -6}, {39.6, -6}, {39.6, -14.4}}, color = {0, 0, 255}));
  connect(FlowJoin2.out, HPFWH.flangeA) annotation(
    Line(points = {{42, -21.6}, {42, -24}, {22, -24}, {22, -35.74}}, color = {0, 0, 255}));
  connect(PowerSensor.power, Load.referencePower) annotation(
    Line(points = {{201.2, 54.6}, {201.2, 60}, {270, 60}, {270, 30}, {259.3, 30}}, color = {0, 0, 127}));
  connect(T_LPTurbine1_out.flange, FlowSplit3.in1) annotation(
    Line(points = {{118, 71.6}, {118, 66}, {126, 66}, {126, 74}, {132.4, 74}}, color = {0, 0, 255}));
  connect(T_LPTurbine2_out.flange, FlowJoin4.in1) annotation(
    Line(points = {{184, 63.6}, {184, 56}, {186, 56}, {186, 50}, {189.6, 50}, {189.6, 13.6}}, color = {0, 0, 255}));
  connect(T_lpfwh_shell_side_in.flange, LPFWH.flangeA) annotation(
    Line(points = {{150, -24.4}, {146, -24.4}, {146, -26}, {139, -26}, {139, -35.74}}, color = {0, 0, 255}));
  connect(T_lpfwh_shell_side_out.flange, LPBleedValve.inlet) annotation(
    Line(points = {{162, -78.4}, {162, -86}, {182, -86}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB1, T_deaerator_in.flange) annotation(
    Line(points = {{125.74, -49}, {110, -49}, {110, -8}, {79, -8}, {79, -16}, {72, -16}, {72, -10.4}, {70, -10.4}}, color = {0, 0, 255}));
  connect(HPT.inlet, SteamValve.outlet) annotation(
    Line(points = {{-31.8, 59.6}, {-38.9, 59.6}, {-38.9, 56}, {-44, 56}}, color = {0, 0, 255}));
  connect(FlowSplit1.out2, SteamValve.inlet) annotation(
    Line(points = {{-64, 71}, {-64, 56}, {-56, 56}}, color = {0, 0, 255}));
  connect(SteamValve.cmd, const6.y) annotation(
    Line(points = {{-50, 60.8}, {-48, 60.8}, {-48, 71}, {-46.3, 71}}, color = {0, 0, 127}));
  connect(CNDpump.outfl, LPFWH.flangeA1) annotation(
    Line(points = {{167.2, -48.4}, {160, -48.4}, {160, -49}, {152.6, -49}}, color = {0, 0, 255}));
  connect(Condenser.waterOut, CNDpump.infl) annotation(
    Line(points = {{192, -30}, {192, -52.4}, {178.4, -52.4}}, color = {0, 0, 255}));
  connect(FWpump.outfl, HPFWH.flangeA1) annotation(
    Line(points = {{51.2, -48.4}, {42, -48.4}, {42, -49}, {36.4, -49}}, color = {0, 0, 255}));
  connect(deaerator.outlet[1], FWpump.infl) annotation(
    Line(points = {{77, -39.75}, {77, -52.4}, {62.4, -52.4}}, color = {0, 0, 255}));
  connect(T_deaerator_out.flange, FWpump.infl) annotation(
    Line(points = {{84, -54.4}, {84, -58}, {74, -58}, {74, -52.4}, {62.4, -52.4}}, color = {0, 0, 255}));
  connect(hcotsg.flangeB1, FlowSplit1.in1) annotation(
    Line(points = {{-104.2, 37.66}, {-104.2, 72}, {-70, 72}, {-70, 73}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB1, hcotsg.flangeA1) annotation(
    Line(points = {{7.96, -49}, {-103.26, -49}, {-103.26, -36.6}}, color = {0, 0, 255}));
  connect(T_FW.flange, hcotsg.flangeA1) annotation(
    Line(points = {{-36, -38.4}, {-36, -49}, {-103.26, -49}, {-103.26, -36.6}}, color = {0, 0, 255}));
  annotation(
    experiment(StopTime = 5000, __Dymola_Algorithm = "Dassl"));
end HCOTSG_BoP_WithPumps;
