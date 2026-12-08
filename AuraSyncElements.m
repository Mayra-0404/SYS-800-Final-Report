% Define nodes for AuraSync elements
nodes = {'SensorArray', 'MicroController', 'BLEModem', 'MobileApp', 'CloudGateway'};

% Define signal flow edges
source      = {'SensorArray',     'SensorArray',    'MicroController', 'BLEModem',  'MobileApp'};
destination = {'MicroController', 'MicroController', 'BLEModem',       'MobileApp', 'CloudGateway'};
labels      = {'rawTempData',     'motionData',     'filteredPayload', 'BLE Telemetry', 'EHR Export'};

% Create graph object
G = digraph(source, destination);

% Plot architecture graph
figure('Name', 'AuraSync Signal Flow Diagram', 'Color', 'w');
p = plot(G, 'Layout', 'layered', 'NodeFontSize', 12, 'MarkerSize', 8);
labeledge(p, source, destination, labels);
title('AuraSync System Flow Architecture');