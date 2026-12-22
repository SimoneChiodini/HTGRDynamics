within HTGRDynamics.SteamGenerator;

model HCOTSG_StandAlone
  import Modelica.Constants.pi;
  import Modelica.Math.cos;
  //----------------------------------------------------------------------------------------------------------------------------------
  //PrimarySide parameters
  //----------------------------------------------------------------------------------------------------------------------------------
  parameter Integer Nodes = 25 "Number of volumes";
  parameter Integer N_tubes = 931 "Total number of tubes";
  parameter Modelica.Units.SI.Length L_tubes = 72 "Tubes total length";
  parameter Modelica.Units.SI.Length H_core = 15.34 "Elevation of outlet over inlet";
  parameter Modelica.Units.SI.Diameter D_iv = 0.459 "Assembly diameter";
  parameter Modelica.Units.SI.Diameter d_ext = 0.021 "External diameter of tube";
  parameter Modelica.Units.SI.Angle alpha = 0.2147 "inclination angle of tubes --> corresponds to 12,3°";
  parameter Modelica.Units.SI.Area A_tot = (D_iv^2) * pi * 0.25 * 19 "Total passing area (tubes + assembly)";
  parameter Modelica.Units.SI.Area A_tubes = (N_tubes * pi * d_ext^2)/(4 * cos(alpha)) "Total tubes area";
  parameter Modelica.Units.SI.Area A_He = A_tot - A_tubes;
  parameter Modelica.Units.SI.Length PL = 0.189 "longitudinal pitch";
  parameter Modelica.Units.SI.Diameter Deq = sqrt((D_iv^2 * PL)/sqrt((pi * D_iv)^2 + PL^2) - (N_tubes/19) *  d_ext^2);
  //----------------------------------------------------------------------------------------------------------------------------------
  //Wall parameters
  //----------------------------------------------------------------------------------------------------------------------------------
  parameter Modelica.Units.SI.Diameter d_int = 0.01678 "internal diameter of the tube";
  parameter Modelica.Units.SI.Diameter d_avg = (d_ext + d_int)/2 "mean diameter";
  parameter Modelica.Units.SI.Thickness s = (d_ext - d_int)/2 "wall thickness";
  parameter Modelica.Units.SI.Length L1 = 23 "length of tube for zone 1 (2-1/4Cr1Mo)";
  parameter Modelica.Units.SI.Length L2 = 17 "length of tube for zone 2 (Incoloy 800H)";
  parameter Modelica.Units.SI.Length L3 = L_tubes - L1 - L2 "length of tube for zone 3 (Inconel 625)";
  //Thermal properties @ average T for the three regions (T1: 280°C, T2: 450°C, T3: 650°C)
  parameter Modelica.Units.SI.Density rho1 = 7750;
  parameter Modelica.Units.SI.Density rho2 = 7850;
  parameter Modelica.Units.SI.Density rho3 = 8250;
  parameter Modelica.Units.SI.SpecificHeatCapacity cp1 = 540;
  parameter Modelica.Units.SI.SpecificHeatCapacity cp2 = 570;
  parameter Modelica.Units.SI.SpecificHeatCapacity cp3 = 620;
  //Mean value parameters calculation
  parameter Modelica.Units.SI.Density rho_eq = (rho1*L1 + rho2*L2 + rho3*L3)/L_tubes;
  parameter Modelica.Units.SI.Mass M_tot = N_tubes * pi * d_avg * s * L_tubes * rho_eq;
  parameter Modelica.Units.SI.SpecificHeatCapacity cm_eq = (rho1*L1*cp1 + rho2*L2*cp2 + rho3*L3*cp3)/(rho_eq * L_tubes);
  //----------------------------------------------------------------------------------------------------------------------------------
  //SecondarySide parameters
  //----------------------------------------------------------------------------------------------------------------------------------
  parameter Modelica.Units.SI.Area A_H2O = (pi*d_int^2)/4;
  //----------------------------------------------------------------------------------------------------------------------------------
  //PRIMARY SIDE
  //----------------------------------------------------------------------------------------------------------------------------------
  ThermoPower.Gas.Flow1DFV PrimarySide(
    redeclare package Medium = Modelica.Media.IdealGases.SingleGases.He,
    N = Nodes + 1,
    Nw = Nodes,
    Nt = N_tubes,
    L = L_tubes,
    H = H_core,
    A = A_He/N_tubes,
    omega = pi*d_ext,
    Dhyd = Deq,
    FFtype = ThermoPower.Choices.Flow1D.FFtypes.NoFriction,
    Kfc = 1,
    e = 1e-6,
    redeclare model HeatTransfer =
        ThermoPower.Thermal.HeatTransferFV.RamachandraCorrelation,
    wnom = 80, Tin(displayUnit = "K"), p(displayUnit = "Pa"))  annotation (
    Placement(transformation(origin = {-60, 2}, extent = {{-16, -16}, {16, 16}}, rotation = -90)));

  ThermoPower.Gas.SourceMassFlow sourceMassFlow(redeclare package Medium =
        Modelica.Media.IdealGases.SingleGases.He,
    T=1023.15,
    w0 = 80)  annotation (
    Placement(transformation(origin = {-90, 46}, extent = {{-10, -10}, {10, 10}})));
  ThermoPower.Gas.SinkPressure sinkPressure(
    p0(displayUnit = "Pa") = 6e6,
    redeclare package Medium = Modelica.Media.IdealGases.SingleGases.He)  annotation (
    Placement(transformation(origin = {-90, -40}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
  //----------------------------------------------------------------------------------------------------------------------------------
  //COUNTER-CURRENT FLOW TOPOLOGY
  //----------------------------------------------------------------------------------------------------------------------------------
  ThermoPower.Thermal.HeatExchangerTopologyFV heatExchangerTopologyFV(
    Nw = Nodes,
    redeclare model HeatExchangerTopology =
        ThermoPower.Thermal.HeatExchangerTopologies.CounterCurrentFlow)                                      annotation (
    Placement(transformation(origin = {-23.1885, 2.19514}, extent = {{-14.7952, -15.6886}, {14.7952, 15.6886}}, rotation = 90)));
  //----------------------------------------------------------------------------------------------------------------------------------
  //WALL
  //----------------------------------------------------------------------------------------------------------------------------------
  ThermoPower.Thermal.MetalWallFV Wall(
    Nw = Nodes,
    M = M_tot,
    cm = cm_eq,
    WallRes = false)  annotation (
    Placement(transformation( origin = {17, 1}, extent = {{-15, -15}, {15, 15}}, rotation = -90)));
  //----------------------------------------------------------------------------------------------------------------------------------
  //SECONDARY SIDE
  //----------------------------------------------------------------------------------------------------------------------------------
  ThermoPower.Water.Flow1DFV2ph SecondarySide(
    N = Nodes + 1,
    Nw = Nodes,
    Nt = N_tubes,
    L = L_tubes,
    H = -H_core,
    A = A_H2O,
    omega = pi*d_int,
    Dhyd = d_int,
    FFtype = ThermoPower.Choices.Flow1D.FFtypes.NoFriction,
    e = 1e-6,
    redeclare model HeatTransfer =
        ThermoPower.Thermal.HeatTransferFV.DittusBoelter,
    redeclare package Medium = Modelica.Media.Water.StandardWater,
    wnom = 77, p(displayUnit = "Pa"))  annotation (
    Placement(transformation(origin = {54, 2}, extent = {{-16, -16}, {16, 16}}, rotation = 90)));

 ThermoPower.Water.SourceMassFlow SecondarySideWaterMassFlowRate(
   w0 = 77,
   use_T = true,
   T = 483.15,
   redeclare package Medium = Modelica.Media.Water.StandardWater)  annotation (
    Placement(transformation(origin = {84, -40}, extent = {{-10, -10}, {10, 10}}, rotation = 180)));
 ThermoPower.Water.SinkPressure sinkPressureSteam(
   p0(displayUnit = "Pa") = 1.67e7,
   redeclare package Medium = Modelica.Media.Water.StandardWater)  annotation (
    Placement(transformation(origin = {82, 42}, extent = {{-10, -10}, {10, 10}})));
 inner ThermoPower.System system(initOpt = ThermoPower.Choices.Init.Options.steadyState)  annotation (
    Placement(transformation(origin = {-76, 82}, extent = {{-10, -10}, {10, 10}})));
  ThermoPower.Water.SensT1 T_SG_out_ss
    annotation (Placement(transformation(extent={{54,50},{74,70}})));
equation
 connect(sourceMassFlow.flange, PrimarySide.infl) annotation (
    Line(points = {{-80, 46}, {-80, 44}, {-60, 44}, {-60, 18}}, color = {159, 159, 223}));
 connect(PrimarySide.outfl, sinkPressure.flange) annotation (
    Line(points = {{-60, -14}, {-60, -40}, {-80, -40}}, color = {159, 159, 223}));
 connect(SecondarySideWaterMassFlowRate.flange, SecondarySide.infl) annotation (
    Line(points = {{74, -40}, {54, -40}, {54, -14}}, color = {0, 0, 255}));
 connect(SecondarySide.outfl, sinkPressureSteam.flange) annotation (
    Line(points = {{54, 18}, {54, 42}, {72, 42}}, color = {0, 0, 255}));
 connect(SecondarySide.wall, Wall.int) annotation (
    Line(points={{46,2},{34,2},{34,1},{21.5,1}},
                                      color = {255, 127, 0}));
 connect(PrimarySide.wall, heatExchangerTopologyFV.side1) annotation (
    Line(points={{-52,2},{-40,2},{-40,2.19514},{-27.8951,2.19514}},
                                        color = {255, 127, 0}));
 connect(heatExchangerTopologyFV.side2, Wall.ext) annotation (
    Line(points={{-18.325,2.19514},{-10,2.19514},{-10,2},{-3.65,2},{-3.65,1},
          {12.35,1}},                  color = {255, 127, 0}));

  connect(T_SG_out_ss.flange, sinkPressureSteam.flange)
    annotation (Line(points={{64,56},{64,42},{72,42}}, color={0,0,255}));
end HCOTSG_StandAlone;
