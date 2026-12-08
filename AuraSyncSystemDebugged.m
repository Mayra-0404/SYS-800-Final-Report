% Create a new System Composer Architecture Model for AuraSync
modelName = 'AuraSync_System_Architecture';

% Close if already open in memory to prevent conflicts
if bdIsLoaded(modelName)
    close_system(modelName, 0);
end

% Create and load the architecture model
archModel = systemcomposer.createModel(modelName);
arch = archModel.Architecture;

% 1. Add Subsystems (BDD Elements)
bandComponent  = addComponent(arch, 'WearableBand');
appComponent   = addComponent(arch, 'MobileApp');
cloudComponent = addComponent(arch, 'CloudGateway');

% 2. Add WearableBand Internal Sub-blocks (IBD Elements)
bandArch = bandComponent.Architecture;
sensors = addComponent(bandArch, 'SensorArray');
mcu     = addComponent(bandArch, 'MicroController');
ble     = addComponent(bandArch, 'BLEModem');
power   = addComponent(bandArch, 'PowerModule');

% 3. Add Ports to WearableBand Internal Components
p_tempOut   = addPort(sensors, 'rawTempData', 'out');
p_motionOut = addPort(sensors, 'motionData', 'out');

p_tempIn    = addPort(mcu, 'tempIn', 'in');
p_motionIn  = addPort(mcu, 'motionIn', 'in');
p_payloadOut = addPort(mcu, 'filteredPayload', 'out');

p_payloadIn = addPort(ble, 'payloadIn', 'in');
p_bleOut    = addPort(ble, 'bleOutput', 'out');

p_pwrOut    = addPort(power, 'powerSupply', 'out');
p_blePwrIn  = addPort(ble, 'powerIn', 'in');

% 4. Connect the Ports inside WearableBand (IBD Connections)
connect(bandArch, p_tempOut, p_tempIn);
connect(bandArch, p_motionOut, p_motionIn);
connect(bandArch, p_payloadOut, p_payloadIn);
connect(bandArch, p_pwrOut, p_blePwrIn);

% Open and save the model
open(archModel);
save(archModel);
disp('AuraSync System Composer Model successfully created!');