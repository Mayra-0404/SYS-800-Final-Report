% Create a new System Composer Architecture Model for AuraSync
modelName = 'AuraSync_System_Architecture';
open_system(new_system(modelName, 'Architecture'));

% Get root architecture context
app = systemcomposer.loadModel(modelName);
arch = app.Architecture;

% 1. Add Subsystems (BDD Elements)
bandComponent  = addCompositionComponent(arch, 'WearableBand');
appComponent   = addCompositionComponent(arch, 'MobileApp');
cloudComponent = addCompositionComponent(arch, 'CloudGateway');

% 2. Add WearableBand Internal Sub-blocks (IBD Elements)
bandArch = bandComponent.Architecture;
sensors = addCompositionComponent(bandArch, 'SensorArray');
mcu     = addCompositionComponent(bandArch, 'MicroController');
ble     = addCompositionComponent(bandArch, 'BLEModem');
power   = addCompositionComponent(bandArch, 'PowerModule');

% 3. Add Ports to WearableBand Internal Components
addPort(sensors.Architecture, 'rawTempData', 'out');
addPort(sensors.Architecture, 'motionData', 'out');

addPort(mcu.Architecture, 'tempIn', 'in');
addPort(mcu.Architecture, 'motionIn', 'in');
addPort(mcu.Architecture, 'filteredPayload', 'out');

addPort(ble.Architecture, 'payloadIn', 'in');
addPort(ble.Architecture, 'bleOutput', 'out');

% Save model
save_system(modelName);
disp('AuraSync System Composer Model successfully created!');