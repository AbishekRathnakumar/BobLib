within BobLib.Resources.VehicleDefn;

record OrionRecord

  import BobLib.Resources.VehicleRecord.Chassis.Suspension.Templates.MassRecord;
  
  import TireModel = BobLib.Resources.VehicleRecord.Chassis.Suspension.Templates.Tire.MF52;
  import Wheel = BobLib.Resources.VehicleRecord.Chassis.Suspension.Templates.Tire;
  import Rack = BobLib.Resources.VehicleRecord.Chassis.Suspension.Templates.SteeringRack;
  import Stabar = BobLib.Resources.VehicleRecord.Chassis.Suspension.Templates.Stabar;
  import DW = BobLib.Resources.VehicleRecord.Chassis.Suspension.Templates.DoubleWishbone;
  import Axle = BobLib.Resources.VehicleRecord.Chassis.Suspension;
  
  parameter Axle.AxleDWRecord pFrAxleDW(
    bellcrankPivot = {-0.042144464098, 0.250754351932, 0.370010000136},
    bellcrankPivotAxis = {0.95754655, -0.26587315, -0.11142744},
    bellcrankPickup1 = {-0.029010173628, 0.2971411507, 0.37219698865},
    bellcrankPickup2 = {-0.014493326106, 0.348410770284, 0.374614186762},
    bellcrankPickup3 = {-0.01102742905, 0.34553503283, 0.411259910778},
    rodMount = {0.006762552642, 0.525610676234, 0.134465050856},
    shockMount = {-0.020673469702, 0.247847085458, 0.561456926868});
  
  parameter Stabar.StabarRecord pFrStabar(
    leftArmEnd = {-0.03682914, 0.2667, 0.11597939},
    leftBarEnd = {-0.10664664, 0.2667, 0.11811},
    barRate = 258);
    
  parameter Wheel.Templates.PartialWheelRecord pFrPartialWheel(
    R0 = 0.2045,
    rimR0 = 0.2045*0.625,
    rimWidth = 0.2045*0.625*1.4,
    staticAlpha = 0,  // in DEG
    staticGamma = 0); // in DEG
  
  parameter Rack.RackAndPinionRecord pRack(
    leftPickup = {0.05715, 0.2260092, 0.1137158},
    cFactor = 0.0889);
  
  parameter DW.WishboneUprightLoopRecord pFrDW(
    upperFore_i = {0.1016, 0.237744, 0.2143252},
    upperAft_i = {-0.0680974, 0.2356358, 0.215138},
    lowerFore_i = {0.1016, 0.226314, 0.08001},
    lowerAft_i = {-0.0762, 0.226314, 0.08001},
    upper_o = {-0.0092964, 0.5420106, 0.2679954},
    lower_o = {0.0029972, 0.562991, 0.1139952},
    tie_o = {0.0569976, 0.546989, 0.1522222},
    wheelCenter = {0, 0.606110767456, 0.199898});
    
  parameter Axle.Templates.AxleMassRecord pFrAxleMass(
    unsprungMass = MassRecord(m = 7.8160579,
                              rCM = {-0.0061298, 0.60174377, 0.19797979},
                              inertia = {{0.10580066, 0.00038293, 0.00058877}, {0.00038293, 0.16064008, -0.00075416}, {0.00058877, -0.00075416, 0.10801766}}),
    ucaMass = MassRecord(m = 0.55776965,
                         rCM = {-0.00187916, 0.45854113, 0.25343195},
                         inertia = {{0.00700626, -0.00058434, -0.0001073}, {-0.00058434, 0.0011635, 0.00116272}, {-0.0001073, 0.00116272, 0.00762498}}),
    lcaMass = MassRecord(m = 0.5182905,
                         rCM = {0.00803455, 0.40581792, 0.09882118},
                         inertia = {{0.00649759, -0.00017572, -0.00001824}, {-0.00017572, 0.00145437, 0.00068888}, {-0.00001824, 0.00068888, 0.00776251}}),
    tieMass = MassRecord(m = 0.13459415,
                         rCM = {0.05709287, 0.34616483, 0.1281302},
                         inertia = {{0.00178949, -0.00000083, -0.0000001}, {-0.00000083, 0.00002994, 0.00021109}, {-0.0000001, 0.000211, 0.001764}}));
  
  parameter Wheel.Wheel1DOF_YRecord pFrTireDOF(wheelJ = 0.02);
  
  parameter TireModel.MF52Record pFrTireModel(
    // Setup
    setup = TireModel.SetupRecord(FNOMIN = 650.0, UNLOADED_RADIUS = pFrPartialWheel.R0),

    // Fx - Pure
    fxPure = TireModel.PureSlip.FxPureRecord(
      LFZO = 1.0, LGAX = 1.0,
      PCX1 = 1.65,
      PDX1 = 1.05, PDX2 = -0.08, PDX3 = 2.0,
      PKX1 = 20.27463187, PKX2 = 0.0, PKX3 = -0.1,
      PHX1 = 0.0, PHX2 = 0.0,
      PVX1 = 0.0, PVX2 = 0.0,
      PEX1 = 0.0, PEX2 = 0.0, PEX3 = 0.0, PEX4 = 0.0,
      LCX  = 1.0, LMUX = 1.0, LKX  = 1.0, LHX  = 1.0, LVX  = 1.0, LEX  = 1.0, LXAL = 1.0),

    // Fx - Combined
    fxCombined = TireModel.CombinedSlip.FxCombinedRecord(
      RBX1 = 13.0, RBX2 = 6.0,
      RCX1 = 1.0,
      REX1 = 0.0, REX2 = 0.0,
      RHX1 = 0.0,
      RVX1 = 0.0, RVX2 = 0.0),

    // Fy - Pure
    fyPure = TireModel.PureSlip.FyPureRecord(
      LFZO = 1.0, LGAY = 1.0,
      PCY1 = 1.45,
      PDY1 = -1.05, PDY2 = 0.09, PDY3 = 3.0,
      PKY1 = -27.4, PKY2 = 2.0, PKY3 = 0.5,
      PHY1 = 0.0, PHY2 = 0.0, PHY3 = 0.03,
      PVY1 = 0.0, PVY2 = 0.0, PVY3 = 0.0, PVY4 = 0.0,
      PEY1 = 0.0, PEY2 = 0.0, PEY3 = 0.0, PEY4 = 0.0,
      LCY  = 1.0, LMUY = 1.0, LEY  = 1.0, LKY  = 1.0, LHY  = 1.0, LVY  = 1.0,
      LYKA  = 1.0, LVYKA = 1.0
    ),

    // Fy - Combined
    fyCombined = TireModel.CombinedSlip.FyCombinedRecord(
      RBY1 = 12.0, RBY2 = 6.0, RBY3 = 0.0,
      RCY1 = 1.0,
      REY1 = 0.0, REY2 = 0.0,
      RHY1 = 0.0, RHY2 = 0.0,
      RVY1 = 0.0, RVY2 = 0.0, RVY3 = 0.0, RVY4 = 0.0, RVY5 = 0.0, RVY6 = 0.0),

    // Mx
    mxPure = TireModel.PureSlip.MxPureRecord(
      QSX1 = 0.0, QSX2 = 0.25, QSX3 = 0.03,
      LMX  = 1.0, LVMX = 1.0),

    mxCombined = TireModel.CombinedSlip.MxCombinedRecord(),

    // My - Pure
    myPure = TireModel.PureSlip.MyPureRecord(
      QSY1 = 0.015, QSY2 = 0.0, QSY3 = 0.0, QSY4 = 0.0,
      Vref = 15.0, LMY  = 1.0
    ),

    myCombined = TireModel.CombinedSlip.MyCombinedRecord(),

    // Mz - Pure
    mzPure = TireModel.PureSlip.MzPureRecord(
      QBZ1=9.0, QBZ2=-1.0, QBZ3=0.0, QBZ4=0.0, QBZ5=0.0,
      QCZ1=1.2,
      QDZ1=0.1, QDZ2=-0.02, QDZ3=0.0, QDZ4=0.0,
      QEZ1=0.0, QEZ2=0.0, QEZ3=0.0, QEZ4=0.0, QEZ5=0.0,
      QHZ1=0.0, QHZ2=0.0, QHZ3=0.0, QHZ4=0.0,
      QBZ9=0.0, QBZ10=0.0,
      QDZ6=0.0, QDZ7=0.0, QDZ8=-0.06, QDZ9=0.0,
      LTR=1.0, LRES=1.0, LKY=1.0, LMUY=1.0, LGAZ=1.0),

    // Mz - Combined
    mzCombined = TireModel.CombinedSlip.MzCombinedRecord(
      SSZ1=0.0, SSZ2=0.0, SSZ3=0.0, SSZ4=0.0,
      RVY1=0.0, RVY2=0.0, RVY3=0.0,
      RVY4=0.0, RVY5=0.0, RVY6=0.0,
      LS=1.0, LVYKA=1.0));

end OrionRecord;
