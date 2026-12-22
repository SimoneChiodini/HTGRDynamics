within HTGRDynamics.SteamGenerator.Archive;

model HCOTSG_v2_AltConvention
  import Modelica.Constants.pi;
  import Modelica.Math.cos;
// Connettori primario (Elio)
  // Connettori secondario (Acqua/Vapore)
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
    Placement(transformation(origin={-59,1},    extent={{-17,-17},{17,17}},      rotation = -90)));
  //----------------------------------------------------------------------------------------------------------------------------------
  //COUNTER-CURRENT FLOW TOPOLOGY
  //----------------------------------------------------------------------------------------------------------------------------------
  ThermoPower.Thermal.HeatExchangerTopologyFV heatExchangerTopologyFV(
    Nw = Nodes, redeclare model HeatExchangerTopology =
        ThermoPower.Thermal.HeatExchangerTopologies.CounterCurrentFlow)                                      annotation (
    Placement(transformation(origin={-23.4385,0.4952},     extent={{
            -16.4952,-17.4385},{16.4952,17.4385}},                                                              rotation = 90)));
  //----------------------------------------------------------------------------------------------------------------------------------
  //WALL
  //----------------------------------------------------------------------------------------------------------------------------------
  ThermoPower.Thermal.MetalWallFV Wall(
    Nw = Nodes,
    M = M_tot,
    cm = cm_eq,
    WallRes = false)  annotation (
    Placement(transformation( origin={19,1},    extent={{-17,-17},{17,17}},      rotation = -90)));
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
    Placement(transformation(origin={55,1},    extent={{-17,-17},{17,17}},      rotation = 90)));
  ThermoPower.Water.FlangeA flangeA1
    annotation (Placement(transformation(extent={{32,-90},{52,-70}})));
  ThermoPower.Water.FlangeB flangeB1
    annotation (Placement(transformation(extent={{30,68},{50,88}})));
  ThermoPower.Gas.FlangeA flangeA
    annotation (Placement(transformation(extent={{-50,68},{-30,88}})));
  ThermoPower.Gas.FlangeB flangeB
    annotation (Placement(transformation(extent={{-50,-90},{-30,-70}})));
equation
  connect(SecondarySide.wall, Wall.int) annotation (
    Line(points={{46.5,1},{24.1,1}},  color = {255, 127, 0}));

  connect(heatExchangerTopologyFV.side2, Wall.ext) annotation (Line(points={{
          -18.0326,0.4952},{13.73,0.4952},{13.73,1}},   color={255,127,0}));
  connect(PrimarySide.wall, heatExchangerTopologyFV.side1) annotation (Line(
        points={{-50.5,1},{-28.6701,1},{-28.6701,0.4952}}, color={255,127,0}));
  connect(flangeA, PrimarySide.infl) annotation (Line(points={{-40,78},{-59,
          78},{-59,18}}, color={159,159,223}));
  connect(PrimarySide.outfl, flangeB) annotation (Line(points={{-59,-16},{
          -60,-16},{-60,-80},{-40,-80}}, color={159,159,223}));
  connect(flangeA1, SecondarySide.infl) annotation (Line(points={{42,-80},{
          55,-80},{55,-16}}, color={0,0,255}));
  connect(SecondarySide.outfl, flangeB1)
    annotation (Line(points={{55,18},{55,78},{40,78}}, color={0,0,255}));
  annotation (
    Icon(coordinateSystem(extent = {{-100, -100}, {100, 100}}), graphics={  Rectangle(lineColor = {255, 127, 0}, fillColor = {255, 170, 85}, fillPattern = FillPattern.Solid, extent = {{-60, -80}, {-10, 80}}), Rectangle(fillColor = {50, 50, 50}, fillPattern = FillPattern.Solid, extent = {{-10, -80}, {10, 80}}), Rectangle(lineColor = {0, 0, 255}, fillColor = {85, 170, 255}, fillPattern = FillPattern.Solid, extent = {{10, -80}, {60, 80}}), Line(points = {{-60, 30}, {60, 30}}, pattern = LinePattern.Dash), Line(points = {{-60, -30}, {60, -30}}, pattern = LinePattern.Dash)}));
end HCOTSG_v2_AltConvention;
