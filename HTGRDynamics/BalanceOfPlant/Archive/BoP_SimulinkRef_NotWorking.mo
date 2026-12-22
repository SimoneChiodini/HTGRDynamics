within HTGRDynamics.BalanceOfPlant.Archive;

model BoP_SimulinkRef_NotWorking
  ThermoPower.Water.SourceMassFlow Source_Steam(w0 = 77, p0(displayUnit = "MPa") = 16700000, use_T = false, T(displayUnit = "K"), redeclare package Medium = ThermoPower.Water.StandardWater, h = 3476.5e3) annotation(
    Placement(transformation(origin = {-185, 49}, extent = {{-9, -9}, {9, 9}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.SteamTurbine_variableEta HPT(PRstart = 6.26, eta_mech = 0.98, redeclare package Medium = ThermoPower.Water.StandardWater, pin(start = 16600000, displayUnit = "MPa", fixed = false), eta_iso_nom = 0.87255, Kt = 0.0021401437, wnom = 59.29, pnom(displayUnit = "MPa") = 16600000) annotation(
    Placement(transformation(origin = {-117, 16}, extent = {{-11, -12}, {11, 12}})));
  Modelica.Mechanics.Rotational.Sensors.PowerSensor Power_sensor annotation(
    Placement(transformation(origin = {112, 16}, extent = {{6, -6}, {-6, 6}}, rotation = -180)));
  ThermoPower.Electrical.Generator Electrical_generator(Pnom(displayUnit = "MW") = 70000000, eta = 0.98) annotation(
    Placement(transformation(origin = {136, 16}, extent = {{-10, -10}, {10, 10}})));
  inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState) annotation(
    Placement(transformation(extent = {{4, 74}, {24, 94}})));
  ThermoPower.Water.ValveLin valveLin(Kv = 59.29/1e5) annotation(
    Placement(transformation(extent = {{-148, 22}, {-136, 34}})));
  Modelica.Blocks.Sources.Constant const(k = 1) annotation(
    Placement(transformation(extent = {{-146, 52}, {-140, 58}})));
  //parameter Real Kt1(fixed = false, start = 0.1);
  //parameter Real Kt2(fixed = false, start = 0.1);
  //parameter Real hshell(fixed = false, start = 1000);
  ThermoPower.Electrical.Load load(Pnom = 170e6, usePowerInput = true) annotation(
    Placement(transformation(extent = {{196, -42}, {176, -22}})));
  ThermoPower.Water.FlowSplit Flow_split2(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-91, 35}, extent = {{-5, -5}, {5, 5}})));
  ThermoPower.Water.ValveLin valveLin1(Kv = 6.52/1e5) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, rotation = 270, origin = {-88, 0})));
  Modelica.Blocks.Sources.Constant const1(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-69, -1})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.MoistureSeparator Moisture_separator(redeclare package Medium = ThermoPower.Water.StandardWater, min_nom = 52.77) annotation(
    Placement(transformation(origin = {-62, 45}, extent = {{-8, -7}, {8, 7}})));
  ThermoPower.Water.FlowSplit Flow_split1(redeclare package Medium = ThermoPower.Water.StandardWater) annotation(
    Placement(transformation(origin = {-161, 41}, extent = {{-5, -5}, {5, 5}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP Reheater(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 12778, Np = 2, L = 14, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 31855000, pt_nom(displayUnit = "MPa") = 2650000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 31.89197, hshell = 20000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB, redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ps_nom(displayUnit = "MPa") = 16700000, ms_nom = 17.71, mt_nom = 49.60, hsi_nom(displayUnit = "kJ/kg") = 3476500, hso_nom(displayUnit = "kJ/kg") = 1677800, hti_nom(displayUnit = "kJ/kg") = 2802500, hto_nom(displayUnit = "kJ/kg") = 3444740) annotation(
    Placement(transformation(origin = {-21, 49}, extent = {{13, -13}, {-13, 13}})));
  ThermoPower.Water.ValveLin valveLin2(Kv = 17.71/141.5e5) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {-21, -7})));
  Modelica.Blocks.Sources.Constant const2(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {-5, -7})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine1(PRstart = 8.83, wnom = 49.60, pnom = 2650000, eta_iso_nom = 0.880655, Kt = 0.0009704414, pin(start = 2650000)) annotation(
    Placement(transformation(extent = {{12, 6}, {32, 26}})));
  ThermoPower.Water.SteamTurbineStodola LPTurbine2(PRstart = 30, wnom = 46.62, pnom = 300000, eta_iso_nom = 0.834375, Kt = 0.0026964704, pin(start = 300000)) annotation(
    Placement(transformation(extent = {{66, 6}, {86, 26}})));
  ThermoPower.Water.FlowSplit flowSplit2 annotation(
    Placement(transformation(extent = {{36, 36}, {48, 48}})));
  ThermoPower.Water.ValveLin valveLin3(Kv = 2.98/1e4) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 270, origin = {51, -7})));
  ThermoPower.Examples.RankineCycle.Models.PrescribedPressureCondenser Condenser1(p(displayUnit = "bar") = 10000, Vtot = 100, initOpt = ThermoPower.Choices.Init.Options.fixedState) annotation(
    Placement(transformation(extent = {{88, -54}, {108, -34}})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP LPFWH(redeclare package ShellMedium = ThermoPower.Water.StandardWater, redeclare package TubeMedium = ThermoPower.Water.StandardWater, Nodes = 11, Nt = 593, Np = 2, L = 9.53, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom(displayUnit = "MW") = 16390000, ps_nom(displayUnit = "bar") = 290000, pt_nom(displayUnit = "bar") = 2200000, dpt_nom(displayUnit = "bar") = 10000, Cf_t = 4297.1025, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter, ms_nom = 30.38, mt_nom = 46.62, hsi_nom(displayUnit = "kJ/kg") = 1146800, hso_nom(displayUnit = "kJ/kg") = 556100, hti_nom(displayUnit = "kJ/kg") = 195000, hto_nom(displayUnit = "kJ/kg") = 546700) annotation(
    Placement(transformation(origin = {45, -81}, extent = {{-17, -17}, {17, 17}})));
  Modelica.Blocks.Sources.Constant const3(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 180, origin = {65, -7})));
  ThermoPower.Water.ThroughMassFlow condenser_pump(w0 = 46.62) annotation(
    Placement(transformation(extent = {{-7, -7}, {7, 7}}, rotation = 180, origin = {87, -81})));
  ThermoPower.Water.FlowJoin flowJoin2 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {46, -44})));
  TANDEM.SMR.BOP.BOP_POLIMI.Components.ShellAndTube_BOP HPFWH(Nt = 831, Np = 2, L = 5.93, di = 0.01422, do = 0.01905, pitch = 27.62e-3, Bfrac = 0.6, CL = 1, CTP = 0.9, km = 17, Qnom = 26540000, ms_nom = 27.4, mt_nom = 77, ps_nom = 2550000, pt_nom = 16700000, hsi_nom(displayUnit = "kJ/kg") = 1860430, hso_nom(displayUnit = "kJ/kg") = 891820, hti_nom(displayUnit = "kJ/kg") = 567390, hto_nom(displayUnit = "kJ/kg") = 912070, dpt_nom = 54600, Cf_t = 1434.8381, hshell = 7000, redeclare model ShellHeatTransfer = ThermoPower.Thermal.HeatTransferFV.HeatTransfer2phDB(gamma_b = 7000), redeclare model TubeHeatTransfer = ThermoPower.Thermal.HeatTransferFV.DittusBoelter) annotation(
    Placement(transformation(extent = {{-70, -98}, {-34, -64}})));
  ThermoPower.Water.ValveLin LP_TAV2(Kv(displayUnit = "(kg/s)/Pa") = 27.4/22.6e5, w(start = 27.4)) annotation(
    Placement(transformation(extent = {{-6, -6}, {6, 6}}, origin = {-20, -120})));
  ThermoPower.Water.SinkPressure sinkPressure1(p0 = 16700000) annotation(
    Placement(transformation(extent = {{-9, -9}, {9, 9}}, rotation = 180, origin = {-111, -81})));
  ThermoPower.Water.FlowJoin flowJoin3 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {-64, -30})));
  ThermoPower.Water.FlowJoin flowJoin4 annotation(
    Placement(transformation(extent = {{-6, 6}, {6, -6}}, rotation = 270, origin = {-52, -48})));
  ThermoPower.Water.ThroughMassFlow Drain_pump(w0 = 30.38) annotation(
    Placement(transformation(origin = {27, -115}, extent = {{-7, -7}, {7, 7}}, rotation = 180)));
  ThermoPower.Water.FlowJoin flowJoin1 annotation(
    Placement(transformation(origin = {-13, -71}, extent = {{-7, 7}, {7, -7}}, rotation = 180)));
  Modelica.Blocks.Sources.Constant const4(k = 1) annotation(
    Placement(transformation(extent = {{-3, -3}, {3, 3}}, rotation = 270, origin = {-19, -89})));
equation
  connect(Power_sensor.flange_b, Electrical_generator.shaft) annotation(
    Line(points = {{118, 16}, {127.4, 16}}));
  connect(valveLin.outlet, HPT.inlet) annotation(
    Line(points = {{-136, 28}, {-132, 28}, {-132, 25.6}, {-125.8, 25.6}}, color = {0, 0, 255}));
  connect(const.y, valveLin.cmd) annotation(
    Line(points = {{-139.7, 55}, {-136, 55}, {-136, 46}, {-142, 46}, {-142, 32.8}}, color = {0, 0, 127}));
  connect(Electrical_generator.port, load.port) annotation(
    Line(points = {{144.6, 16}, {186, 16}, {186, -23.4}}, color = {0, 0, 255}, thickness = 0.5));
  connect(Power_sensor.power, load.referencePower) annotation(
    Line(points = {{107.2, 22.6}, {107.2, 44}, {206, 44}, {206, -32}, {189.3, -32}}, color = {0, 0, 127}));
  connect(Flow_split2.in1, HPT.outlet) annotation(
    Line(points = {{-94, 35}, {-98, 35}, {-98, 25.6}, {-108.2, 25.6}}, color = {0, 0, 255}));
  connect(Flow_split2.out2, valveLin1.inlet) annotation(
    Line(points = {{-88, 33}, {-88, 6}}, color = {0, 0, 255}));
  connect(valveLin1.cmd, const1.y) annotation(
    Line(points = {{-83.2, 0}, {-78, 0}, {-78, -1}, {-72.3, -1}}, color = {0, 0, 127}));
  connect(Flow_split2.out1, Moisture_separator.inlet) annotation(
    Line(points = {{-88, 37}, {-88, 45}, {-70, 45}}, color = {0, 0, 255}));
  connect(Source_Steam.flange, Flow_split1.in1) annotation(
    Line(points = {{-176, 49}, {-172, 49}, {-172, 50}, {-164, 50}, {-164, 41}}, color = {0, 0, 255}));
  connect(Flow_split1.out2, valveLin.inlet) annotation(
    Line(points = {{-158, 39}, {-158, 28}, {-148, 28}}, color = {0, 0, 255}));
  connect(Moisture_separator.steam, Reheater.flangeA1) annotation(
    Line(points = {{-54, 45}, {-54, 44}, {-40, 44}, {-40, 49}, {-31.4, 49}}, color = {0, 0, 255}));
  connect(Flow_split1.out1, Reheater.flangeA) annotation(
    Line(points = {{-158, 43}, {-156, 43}, {-156, 44}, {-152, 44}, {-152, 74}, {-21, 74}, {-21, 59.14}}, color = {0, 0, 255}));
  connect(Reheater.flangeB, valveLin2.inlet) annotation(
    Line(points = {{-21, 38.6}, {-21, 2.66454e-15}}, color = {0, 0, 255}));
  connect(valveLin2.cmd, const2.y) annotation(
    Line(points = {{-15.4, -7}, {-8.3, -7}}, color = {0, 0, 127}));
  connect(LPTurbine1.outlet, flowSplit2.in1) annotation(
    Line(points = {{30, 24}, {32, 24}, {32, 42}, {38.4, 42}}, color = {0, 0, 255}));
  connect(flowSplit2.out1, LPTurbine2.inlet) annotation(
    Line(points = {{45.6, 44.4}, {68, 44.4}, {68, 24}}, color = {0, 0, 255}));
  connect(LPTurbine1.shaft_b, LPTurbine2.shaft_a) annotation(
    Line(points = {{28.4, 16}, {69.4, 16}}, color = {0, 0, 0}));
  connect(flowSplit2.out2, valveLin3.inlet) annotation(
    Line(points = {{45.6, 39.6}, {45.6, 20.8}, {51, 20.8}, {51, 2.66454e-15}}, color = {0, 0, 255}));
  connect(Reheater.flangeB1, LPTurbine1.inlet) annotation(
    Line(points = {{-10.86, 49}, {4, 49}, {4, 24}, {14, 24}}, color = {0, 0, 255}));
  connect(HPT.shaft_b, LPTurbine1.shaft_a) annotation(
    Line(points = {{-109.96, 16}, {15.4, 16}}, color = {0, 0, 0}));
  connect(LPTurbine2.shaft_b, Power_sensor.flange_a) annotation(
    Line(points = {{82.4, 16}, {106, 16}}, color = {0, 0, 0}));
  connect(valveLin3.cmd, const3.y) annotation(
    Line(points = {{56.6, -7}, {61.7, -7}}, color = {0, 0, 127}));
  connect(flowJoin2.out, LPFWH.flangeA) annotation(
    Line(points = {{46, -47.6}, {45, -47.6}, {45, -67.74}}, color = {0, 0, 255}));
  connect(Condenser1.waterOut, condenser_pump.inlet) annotation(
    Line(points = {{98, -54}, {98, -81}, {94, -81}}, color = {0, 0, 255}));
  connect(condenser_pump.outlet, LPFWH.flangeA1) annotation(
    Line(points = {{80, -81}, {58.6, -81}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB, LP_TAV2.inlet) annotation(
    Line(points = {{-52, -94.6}, {-50, -94.6}, {-50, -120}, {-26, -120}}, color = {0, 0, 255}));
  connect(LP_TAV2.outlet, flowJoin2.in1) annotation(
    Line(points = {{-14, -120}, {6, -120}, {6, -32}, {43.6, -32}, {43.6, -40.4}}, color = {0, 0, 255}));
  connect(HPFWH.flangeB1, sinkPressure1.flange) annotation(
    Line(points = {{-66.04, -81}, {-102, -81}}, color = {0, 0, 255}));
  connect(valveLin1.outlet, flowJoin3.in1) annotation(
    Line(points = {{-88, -6}, {-84, -6}, {-84, -22}, {-66.4, -22}, {-66.4, -26.4}}, color = {0, 0, 255}));
  connect(flowJoin3.out, flowJoin4.in1) annotation(
    Line(points = {{-64, -33.6}, {-64, -38}, {-54.4, -38}, {-54.4, -44.4}}, color = {0, 0, 255}));
  connect(valveLin2.outlet, flowJoin4.in2) annotation(
    Line(points = {{-21, -14}, {-22, -14}, {-22, -32}, {-49.6, -32}, {-49.6, -44.4}}, color = {0, 0, 255}));
  connect(flowJoin4.out, HPFWH.flangeA) annotation(
    Line(points = {{-52, -51.6}, {-52, -67.74}}, color = {0, 0, 255}));
  connect(valveLin3.outlet, flowJoin2.in2) annotation(
    Line(points = {{51, -14}, {51, -26}, {48.4, -26}, {48.4, -40.4}}, color = {0, 0, 255}));
  connect(LPTurbine2.outlet, Condenser1.steamIn) annotation(
    Line(points = {{84, 24}, {98, 24}, {98, -34}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB1, flowJoin1.in1) annotation(
    Line(points = {{31.74, -81}, {26, -81}, {26, -68}, {-9, -68}}, color = {0, 0, 255}));
  connect(LP_TAV2.cmd, const4.y) annotation(
    Line(points = {{-20, -115}, {-20, -95.75}, {-19, -95.75}, {-19, -92.3}}, color = {0, 0, 127}));
  connect(Moisture_separator.drain, flowJoin3.in2) annotation(
    Line(points = {{-62, 38}, {-62, 4}, {-50, 4}, {-50, -8}, {-61.6, -8}, {-61.6, -26.4}}, color = {0, 0, 255}));
  connect(flowJoin1.out, HPFWH.flangeA1) annotation(
    Line(points = {{-17, -71}, {-26, -71}, {-26, -81}, {-37.6, -81}}, color = {0, 0, 255}));
  connect(LPFWH.flangeB, Drain_pump.inlet) annotation(
    Line(points = {{46, -94}, {46, -114}, {34, -114}}, color = {0, 0, 255}));
  connect(Drain_pump.outlet, flowJoin1.in2) annotation(
    Line(points = {{20, -114}, {12, -114}, {12, -74}, {-8, -74}}, color = {0, 0, 255}));
  annotation();
end BoP_SimulinkRef_NotWorking;
