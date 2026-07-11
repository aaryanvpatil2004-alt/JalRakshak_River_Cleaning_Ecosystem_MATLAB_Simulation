%% ===================================================================
%  JalRakshak - AI-Based River Monitoring and Cleaning System
%  Multi-Drone and UFV Coordination Simulation
%% ===================================================================
% Description: Simulates UAV detection of floating waste and UFV deployment
% for autonomous river cleaning operations
% 
% System Components:
% - Multiple UAVs with AI cameras for waste detection
% - Central Control Station (CCS) for coordination
% - Multiple UFVs for waste collection and water quality monitoring
% - Real-time GPS tracking and shortest path navigation
%
% Author: River Cleaning Coordination System
% Date: February 2026
%% ===================================================================

clear all; close all; clc;
warning off;

%% Initialize and Run Simulation
fprintf('=============================================================\n');
fprintf('JalRakshak - River Monitoring & Cleaning System Simulation\n');
fprintf('=============================================================\n\n');

% Create simulation instance
sim = RiverCleaningSimulation();

% Initialize all system components
sim.initializeSystem();

% Run the simulation
sim.runSimulation();

% Generate performance report
sim.generateReport();

fprintf('\nSimulation completed successfully!\n');

%% ===================================================================
%  MAIN SIMULATION CLASS
%% ===================================================================

classdef RiverCleaningSimulation < handle
    
    properties
        % System Components
        centralStation      % Central Control Station
        drones             % Array of UAV objects
        ufvs               % Array of UFV objects
        wasteObjects       % Floating waste in the river
        
        % Simulation Parameters
        riverMap           % River environment map
        numDrones = 3      % Number of UAVs
        numUFVs = 2        % Number of UFVs
        numWaste = 15      % Number of waste objects
        
        % Time parameters
        simulationTime = 300  % Total simulation time (seconds)
        timeStep = 1          % Time step (seconds)
        currentTime = 0       % Current simulation time
        
        % Performance Metrics
        detectedWasteCount = 0
        collectedWasteCount = 0
        totalDroneDistance = 0
        totalUFVDistance = 0
        detectionLog = {}
        collectionLog = {}
        
        % Visualization
        fig
        ax
        droneHandles
        ufvHandles
        wasteHandles
        pathHandles
    end
    
    methods
        %% Constructor
        function obj = RiverCleaningSimulation()
            fprintf('Initializing River Cleaning Simulation...\n');
        end
        
        %% Initialize System
        function initializeSystem(obj)
            fprintf('\n--- System Initialization ---\n');
            
            % Create river map
            obj.createRiverMap();
            
            % Initialize Central Control Station
            obj.initializeCentralStation();
            
            % Initialize UAVs (Drones)
            obj.initializeDrones();
            
            % Initialize UFVs
            obj.initializeUFVs();
            
            % Generate floating waste
            obj.generateWaste();
            
            % Setup visualization
            obj.setupVisualization();
            
            fprintf('System initialization complete!\n');
        end
        
        %% Create River Map
        function createRiverMap(obj)
            % Define river boundaries and environment
            obj.riverMap.length = 1000;  % meters
            obj.riverMap.width = 200;    % meters
            obj.riverMap.bounds = [0 obj.riverMap.length 0 obj.riverMap.width];
            
            % River flow direction and speed
            obj.riverMap.flowDirection = [1, 0];  % X direction
            obj.riverMap.flowSpeed = 0.5;         % m/s
            
            fprintf('River map created: %d x %d meters\n', ...
                obj.riverMap.length, obj.riverMap.width);
        end
        
        %% Initialize Central Control Station
        function initializeCentralStation(obj)
            obj.centralStation = CentralControlStation();
            obj.centralStation.position = [500, -50];  % Ground station location
            obj.centralStation.initialize();
            
            fprintf('Central Control Station initialized at [%.1f, %.1f]\n', ...
                obj.centralStation.position);
        end
        
        %% Initialize Drones
        function initializeDrones(obj)
            fprintf('Initializing %d UAVs...\n', obj.numDrones);
            
            obj.drones = UAV.empty(obj.numDrones, 0);
            
            for i = 1:obj.numDrones
                obj.drones(i) = UAV(i);
                
                % Position drones along the river
                xPos = (i-1) * (obj.riverMap.length / (obj.numDrones-1));
                yPos = obj.riverMap.width + 50;  % Above river
                obj.drones(i).position = [xPos, yPos];
                
                % Set patrol path
                obj.drones(i).setPatrolPath(obj.riverMap);
                
                fprintf('  UAV-%d initialized at [%.1f, %.1f]\n', ...
                    i, xPos, yPos);
            end
        end
        
        %% Initialize UFVs
        function initializeUFVs(obj)
            fprintf('Initializing %d UFVs...\n', obj.numUFVs);
            
            obj.ufvs = UFV.empty(obj.numUFVs, 0);
            
            for i = 1:obj.numUFVs
                obj.ufvs(i) = UFV(i);
                
                % Position UFVs at docking stations
                xPos = 50 + (i-1) * 100;
                yPos = 50;
                obj.ufvs(i).position = [xPos, yPos];
                obj.ufvs(i).dockingStation = [xPos, yPos];
                
                fprintf('  UFV-%d initialized at docking station [%.1f, %.1f]\n', ...
                    i, xPos, yPos);
            end
        end
        
        %% Generate Floating Waste
        function generateWaste(obj)
            fprintf('Generating %d waste objects...\n', obj.numWaste);
            
            obj.wasteObjects = WasteObject.empty(obj.numWaste, 0);
            
            for i = 1:obj.numWaste
                obj.wasteObjects(i) = WasteObject(i);
                
                % Random position in river
                xPos = rand() * obj.riverMap.length;
                yPos = 20 + rand() * (obj.riverMap.width - 40);
                obj.wasteObjects(i).position = [xPos, yPos];
                
                % Random waste type
                types = {'Plastic', 'Paper', 'Metal', 'Organic'};
                obj.wasteObjects(i).type = types{randi(4)};
                obj.wasteObjects(i).size = 0.1 + rand() * 0.5;  % 0.1 to 0.6 m
            end
            
            fprintf('%d waste objects generated\n', obj.numWaste);
        end
        
        %% Setup Visualization
        function setupVisualization(obj)
            obj.fig = figure('Name', 'JalRakshak River Cleaning System', ...
                'Position', [100 100 1400 800], 'Color', 'w');
            
            % Main river view
            obj.ax = subplot(1, 2, 1);
            hold on; grid on; axis equal;
            
            % Draw river
            rectangle('Position', [0, 0, obj.riverMap.length, obj.riverMap.width], ...
                'FaceColor', [0.6 0.8 1.0], 'EdgeColor', 'b', 'LineWidth', 2);
            
            % Draw riverbanks
            plot([0 obj.riverMap.length], [0 0], 'Color', [0.4 0.6 0.3], 'LineWidth', 3);
            plot([0 obj.riverMap.length], [obj.riverMap.width obj.riverMap.width], ...
                'Color', [0.4 0.6 0.3], 'LineWidth', 3);
            
            % Initialize handles
            obj.droneHandles = gobjects(obj.numDrones, 1);
            obj.ufvHandles = gobjects(obj.numUFVs, 1);
            obj.wasteHandles = gobjects(obj.numWaste, 1);
            obj.pathHandles = {};
            
            % Plot drones
            for i = 1:obj.numDrones
                obj.droneHandles(i) = plot(obj.drones(i).position(1), ...
                    obj.drones(i).position(2), '^', 'MarkerSize', 12, ...
                    'MarkerFaceColor', [0 0.4 0.8], 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
            end
            
            % Plot UFVs
            for i = 1:obj.numUFVs
                obj.ufvHandles(i) = plot(obj.ufvs(i).position(1), ...
                    obj.ufvs(i).position(2), 's', 'MarkerSize', 14, ...
                    'MarkerFaceColor', [0 0.7 0.4], 'MarkerEdgeColor', 'k', 'LineWidth', 1.5);
            end
            
            % Plot waste
            for i = 1:obj.numWaste
                if obj.wasteObjects(i).detected
                    color = [1 0.5 0];  % Orange for detected
                else
                    color = [0.8 0 0];  % Red for undetected
                end
                obj.wasteHandles(i) = plot(obj.wasteObjects(i).position(1), ...
                    obj.wasteObjects(i).position(2), 'o', 'MarkerSize', 8, ...
                    'MarkerFaceColor', color, 'MarkerEdgeColor', 'k');
            end
            
            % Plot Central Station
            plot(obj.centralStation.position(1), obj.centralStation.position(2), ...
                'p', 'MarkerSize', 20, 'MarkerFaceColor', [0.9 0.7 0.1], ...
                'MarkerEdgeColor', 'k', 'LineWidth', 2);
            text(obj.centralStation.position(1) + 30, obj.centralStation.position(2), ...
                'CCS', 'FontSize', 12, 'FontWeight', 'bold');
            
            xlabel('Distance (m)', 'FontSize', 12);
            ylabel('Distance (m)', 'FontSize', 12);
            title('River Monitoring and Cleaning Operations', 'FontSize', 14, 'FontWeight', 'bold');
            
            % Legend
            legend('River', 'Riverbank', 'UAV', 'UFV', 'Waste', 'CCS', ...
                'Location', 'northoutside', 'Orientation', 'horizontal');
            
            xlim([-100 obj.riverMap.length + 100]);
            ylim([-100 obj.riverMap.width + 150]);
            
            % Status panel
            subplot(1, 2, 2);
            axis off;
            
            drawnow;
        end
        
        %% Run Simulation
        function runSimulation(obj)
            fprintf('\n--- Starting Simulation ---\n');
            fprintf('Duration: %d seconds\n\n', obj.simulationTime);
            
            % Main simulation loop
            for t = 0:obj.timeStep:obj.simulationTime
                obj.currentTime = t;
                
                % Update drone positions and scan for waste
                obj.updateDrones();
                
                % Process detections at Central Control Station
                obj.processCentralStation();
                
                % Update UFV positions and collect waste
                obj.updateUFVs();
                
                % Update waste positions (drift with current)
                obj.updateWaste();
                
                % Update visualization
                if mod(t, 2) == 0  % Update every 2 seconds
                    obj.updateVisualization();
                end
                
                % Display progress
                if mod(t, 30) == 0
                    fprintf('Time: %ds | Detected: %d/%d | Collected: %d/%d\n', ...
                        t, obj.detectedWasteCount, obj.numWaste, ...
                        obj.collectedWasteCount, obj.numWaste);
                end
                
                % Check if all waste collected
                if obj.collectedWasteCount >= obj.numWaste
                    fprintf('\nAll waste collected! Simulation ending early.\n');
                    break;
                end
                
                pause(0.01);
            end
            
            fprintf('\nSimulation completed!\n');
        end
        
        %% Update Drones
        function updateDrones(obj)
            for i = 1:obj.numDrones
                % Move drone along patrol path
                obj.drones(i).updatePosition(obj.timeStep);
                obj.totalDroneDistance = obj.totalDroneDistance + ...
                    obj.drones(i).speed * obj.timeStep;
                
                % Scan for waste
                detectedWaste = obj.scanForWaste(obj.drones(i));
                
                % If waste detected, send to Central Station
                if ~isempty(detectedWaste)
                    for j = 1:length(detectedWaste)
                        obj.sendDetectionToCCS(obj.drones(i), detectedWaste(j));
                    end
                end
            end
        end
        
        %% Scan for Waste
        function detectedWaste = scanForWaste(obj, drone)
            detectedWaste = [];
            
            for i = 1:obj.numWaste
                if ~obj.wasteObjects(i).detected && ~obj.wasteObjects(i).collected
                    % Calculate distance to waste
                    distance = norm(drone.position - obj.wasteObjects(i).position);
                    
                    % Check if within detection range
                    if distance <= drone.detectionRange
                        % Mark as detected
                        obj.wasteObjects(i).detected = true;
                        obj.wasteObjects(i).detectionTime = obj.currentTime;
                        obj.wasteObjects(i).detectedBy = drone.id;
                        obj.detectedWasteCount = obj.detectedWasteCount + 1;
                        
                        detectedWaste = [detectedWaste, i];
                    end
                end
            end
        end
        
        %% Send Detection to CCS
        function sendDetectionToCCS(obj, drone, wasteIdx)
            % Create detection message
            detection.droneID = drone.id;
            detection.wasteID = wasteIdx;
            detection.position = obj.wasteObjects(wasteIdx).position;
            detection.type = obj.wasteObjects(wasteIdx).type;
            detection.size = obj.wasteObjects(wasteIdx).size;
            detection.timestamp = obj.currentTime;
            detection.gpsCoordinates = obj.wasteObjects(wasteIdx).position;
            
            % Send to Central Control Station
            obj.centralStation.receiveDetection(detection);
            
            % Log detection
            obj.detectionLog{end+1} = detection;
            
            fprintf('[T=%ds] UAV-%d detected %s waste at [%.1f, %.1f]\n', ...
                obj.currentTime, drone.id, detection.type, ...
                detection.position(1), detection.position(2));
        end
        
        %% Process Central Station
        function processCentralStation(obj)
            % Process pending detections
            while obj.centralStation.hasPendingDetections()
                detection = obj.centralStation.getNextDetection();
                
                % Find available UFV
                ufvIdx = obj.findAvailableUFV();
                
                if ufvIdx > 0
                    % Assign task to UFV
                    obj.assignTaskToUFV(ufvIdx, detection);
                else
                    % No UFV available, keep in queue
                    obj.centralStation.requeueDetection(detection);
                    break;
                end
            end
        end
        
        %% Find Available UFV
        function ufvIdx = findAvailableUFV(obj)
            ufvIdx = 0;
            
            for i = 1:obj.numUFVs
                if strcmp(obj.ufvs(i).status, 'idle') || ...
                   strcmp(obj.ufvs(i).status, 'docked')
                    ufvIdx = i;
                    return;
                end
            end
        end
        
        %% Assign Task to UFV
        function assignTaskToUFV(obj, ufvIdx, detection)
            % Calculate shortest path
            path = obj.calculateShortestPath(obj.ufvs(ufvIdx).position, ...
                detection.position);
            
            % Assign task
            obj.ufvs(ufvIdx).assignTask(detection, path);
            
            fprintf('[T=%ds] CCS assigned task to UFV-%d -> Target [%.1f, %.1f]\n', ...
                obj.currentTime, ufvIdx, detection.position(1), detection.position(2));
        end
        
        %% Calculate Shortest Path (A* algorithm)
        function path = calculateShortestPath(obj, start, goal)
            % Simple direct path for simulation
            % In real system, this would use A* with obstacle avoidance
            
            numPoints = 20;
            path = zeros(numPoints, 2);
            
            for i = 1:numPoints
                t = (i-1) / (numPoints-1);
                path(i, :) = start + t * (goal - start);
            end
        end
        
        %% Update UFVs
        function updateUFVs(obj)
            for i = 1:obj.numUFVs
                if strcmp(obj.ufvs(i).status, 'navigating')
                    % Move UFV along path
                    moved = obj.ufvs(i).updatePosition(obj.timeStep);
                    obj.totalUFVDistance = obj.totalUFVDistance + moved;
                    
                    % Check if reached target
                    if obj.ufvs(i).reachedTarget()
                        obj.ufvs(i).status = 'collecting';
                        fprintf('[T=%ds] UFV-%d reached target, collecting waste\n', ...
                            obj.currentTime, i);
                    end
                    
                elseif strcmp(obj.ufvs(i).status, 'collecting')
                    % Simulate collection time
                    obj.ufvs(i).collectionTimer = obj.ufvs(i).collectionTimer + obj.timeStep;
                    
                    if obj.ufvs(i).collectionTimer >= obj.ufvs(i).collectionTime
                        % Collection complete
                        wasteIdx = obj.ufvs(i).currentTask.wasteID;
                        obj.wasteObjects(wasteIdx).collected = true;
                        obj.wasteObjects(wasteIdx).collectionTime = obj.currentTime;
                        obj.collectedWasteCount = obj.collectedWasteCount + 1;
                        
                        % Log collection
                        collection.ufvID = i;
                        collection.wasteID = wasteIdx;
                        collection.timestamp = obj.currentTime;
                        obj.collectionLog{end+1} = collection;
                        
                        fprintf('[T=%ds] UFV-%d collected waste #%d\n', ...
                            obj.currentTime, i, wasteIdx);
                        
                        % Return to dock
                        returnPath = obj.calculateShortestPath(obj.ufvs(i).position, ...
                            obj.ufvs(i).dockingStation);
                        obj.ufvs(i).setReturnPath(returnPath);
                    end
                    
                elseif strcmp(obj.ufvs(i).status, 'returning')
                    % Move back to docking station
                    moved = obj.ufvs(i).updatePosition(obj.timeStep);
                    obj.totalUFVDistance = obj.totalUFVDistance + moved;
                    
                    % Check if reached dock
                    if norm(obj.ufvs(i).position - obj.ufvs(i).dockingStation) < 2
                        obj.ufvs(i).status = 'idle';
                        obj.ufvs(i).currentTask = [];
                        fprintf('[T=%ds] UFV-%d returned to dock\n', obj.currentTime, i);
                    end
                end
            end
        end
        
        %% Update Waste Positions
        function updateWaste(obj)
            % Simulate waste drifting with river current
            for i = 1:obj.numWaste
                if ~obj.wasteObjects(i).collected
                    drift = obj.riverMap.flowDirection * obj.riverMap.flowSpeed * obj.timeStep;
                    obj.wasteObjects(i).position = obj.wasteObjects(i).position + drift;
                    
                    % Keep within river bounds
                    obj.wasteObjects(i).position(1) = min(max(obj.wasteObjects(i).position(1), 0), ...
                        obj.riverMap.length);
                end
            end
        end
        
        %% Update Visualization
        function updateVisualization(obj)
            % Update drone positions
            for i = 1:obj.numDrones
                set(obj.droneHandles(i), 'XData', obj.drones(i).position(1), ...
                    'YData', obj.drones(i).position(2));
            end
            
            % Update UFV positions
            for i = 1:obj.numUFVs
                set(obj.ufvHandles(i), 'XData', obj.ufvs(i).position(1), ...
                    'YData', obj.ufvs(i).position(2));
                
                % Draw path if navigating
                if strcmp(obj.ufvs(i).status, 'navigating') && ~isempty(obj.ufvs(i).path)
                    if length(obj.pathHandles) >= i && isvalid(obj.pathHandles{i})
                        delete(obj.pathHandles{i});
                    end
                    subplot(1, 2, 1);
                    obj.pathHandles{i} = plot(obj.ufvs(i).path(:,1), ...
                        obj.ufvs(i).path(:,2), '--', 'Color', [0 0.7 0.4], 'LineWidth', 1.5);
                end
            end
            
            % Update waste positions and colors
            for i = 1:obj.numWaste
                if obj.wasteObjects(i).collected
                    set(obj.wasteHandles(i), 'Visible', 'off');
                else
                    set(obj.wasteHandles(i), 'XData', obj.wasteObjects(i).position(1), ...
                        'YData', obj.wasteObjects(i).position(2));
                    
                    if obj.wasteObjects(i).detected
                        set(obj.wasteHandles(i), 'MarkerFaceColor', [1 0.5 0]);
                    end
                end
            end
            
            % Update status panel
            subplot(1, 2, 2);
            cla; axis off;
            
            statusText = {
                '\bf\fontsize{14}System Status', '';
                sprintf('\\fontsize{11}Time: %d / %d seconds', obj.currentTime, obj.simulationTime), '';
                '\bf\fontsize{12}Waste Statistics:', '';
                sprintf('  Total Waste Objects: %d', obj.numWaste);
                sprintf('  Detected: %d (%.1f%%)', obj.detectedWasteCount, ...
                    100*obj.detectedWasteCount/obj.numWaste);
                sprintf('  Collected: %d (%.1f%%)', obj.collectedWasteCount, ...
                    100*obj.collectedWasteCount/obj.numWaste);
                '';
                '\bf\fontsize{12}UAV Status:', '';
            };
            
            for i = 1:obj.numDrones
                statusText{end+1} = sprintf('  UAV-%d: %s', i, obj.drones(i).status);
            end
            
            statusText{end+1} = '';
            statusText{end+1} = '\bf\fontsize{12}UFV Status:';
            statusText{end+1} = '';
            
            for i = 1:obj.numUFVs
                statusText{end+1} = sprintf('  UFV-%d: %s', i, obj.ufvs(i).status);
            end
            
            statusText{end+1} = '';
            statusText{end+1} = '\bf\fontsize{12}Performance:';
            statusText{end+1} = '';
            statusText{end+1} = sprintf('  UAV Distance: %.1f m', obj.totalDroneDistance);
            statusText{end+1} = sprintf('  UFV Distance: %.1f m', obj.totalUFVDistance);
            
            if obj.detectedWasteCount > 0
                avgDetectionTime = mean([obj.wasteObjects(find([obj.wasteObjects.detected])).detectionTime]);
                statusText{end+1} = sprintf('  Avg Detection Time: %.1f s', avgDetectionTime);
            end
            
            text(0.1, 0.95, statusText, 'Units', 'normalized', ...
                'VerticalAlignment', 'top', 'FontName', 'Courier', 'FontSize', 10);
            
            drawnow;
        end
        
        %% Generate Report
        function generateReport(obj)
            fprintf('\n========================================\n');
            fprintf('SIMULATION PERFORMANCE REPORT\n');
            fprintf('========================================\n\n');
            
            fprintf('Total Simulation Time: %d seconds\n', obj.currentTime);
            fprintf('Number of UAVs: %d\n', obj.numDrones);
            fprintf('Number of UFVs: %d\n\n', obj.numUFVs);
            
            fprintf('--- Waste Management ---\n');
            fprintf('Total Waste Objects: %d\n', obj.numWaste);
            fprintf('Detected: %d (%.1f%%)\n', obj.detectedWasteCount, ...
                100*obj.detectedWasteCount/obj.numWaste);
            fprintf('Collected: %d (%.1f%%)\n\n', obj.collectedWasteCount, ...
                100*obj.collectedWasteCount/obj.numWaste);
            
            fprintf('--- Performance Metrics ---\n');
            fprintf('Total UAV Distance: %.1f m\n', obj.totalDroneDistance);
            fprintf('Total UFV Distance: %.1f m\n', obj.totalUFVDistance);
            
            if obj.detectedWasteCount > 0
                detectedWaste = find([obj.wasteObjects.detected]);
                avgDetectionTime = mean([obj.wasteObjects(detectedWaste).detectionTime]);
                fprintf('Average Detection Time: %.1f s\n', avgDetectionTime);
            end
            
            if obj.collectedWasteCount > 0
                collectedWaste = find([obj.wasteObjects.collected]);
                avgCollectionTime = mean([obj.wasteObjects(collectedWaste).collectionTime]);
                fprintf('Average Collection Time: %.1f s\n', avgCollectionTime);
            end
            
            fprintf('\n--- System Efficiency ---\n');
            if obj.currentTime > 0
                detectionRate = obj.detectedWasteCount / (obj.currentTime / 60);
                collectionRate = obj.collectedWasteCount / (obj.currentTime / 60);
                fprintf('Detection Rate: %.2f objects/minute\n', detectionRate);
                fprintf('Collection Rate: %.2f objects/minute\n', collectionRate);
            end
            
            fprintf('\n========================================\n');
        end
    end
end

%% ===================================================================
%  UAV (DRONE) CLASS
%% ===================================================================

classdef UAV < handle
    properties
        id
        position
        status = 'patrolling'
        speed = 15.0          % m/s
        detectionRange = 80   % meters
        patrolPath
        pathIndex = 1
        battery = 100         % percentage
    end
    
    methods
        function obj = UAV(id)
            obj.id = id;
        end
        
        function setPatrolPath(obj, riverMap)
            % Create zigzag patrol pattern
            numPoints = 50;
            obj.patrolPath = zeros(numPoints, 2);
            
            for i = 1:numPoints
                x = (i-1) * riverMap.length / (numPoints-1);
                y = riverMap.width/2 + 40 * sin(i * 2*pi / 10);
                obj.patrolPath(i, :) = [x, y];
            end
        end
        
        function updatePosition(obj, dt)
            if isempty(obj.patrolPath)
                return;
            end
            
            % Move towards next waypoint
            target = obj.patrolPath(obj.pathIndex, :);
            direction = target - obj.position;
            distance = norm(direction);
            
            if distance < obj.speed * dt
                % Reached waypoint, move to next
                obj.pathIndex = obj.pathIndex + 1;
                if obj.pathIndex > size(obj.patrolPath, 1)
                    obj.pathIndex = 1;  % Loop back
                end
            else
                % Move towards waypoint
                direction = direction / distance;
                obj.position = obj.position + direction * obj.speed * dt;
            end
            
            % Decrease battery
            obj.battery = max(0, obj.battery - 0.01 * dt);
        end
    end
end

%% ===================================================================
%  UFV (UNMANNED FLOATING VESSEL) CLASS
%% ===================================================================

classdef UFV < handle
    properties
        id
        position
        dockingStation
        status = 'idle'       % idle, navigating, collecting, returning
        speed = 3.0           % m/s
        path
        pathIndex = 1
        currentTask
        collectionTime = 10   % seconds to collect waste
        collectionTimer = 0
        capacity = 50         % kg
        currentLoad = 0
    end
    
    methods
        function obj = UFV(id)
            obj.id = id;
        end
        
        function assignTask(obj, detection, path)
            obj.currentTask = detection;
            obj.path = path;
            obj.pathIndex = 1;
            obj.status = 'navigating';
            obj.collectionTimer = 0;
        end
        
        function distance = updatePosition(obj, dt)
            if isempty(obj.path) || obj.pathIndex > size(obj.path, 1)
                distance = 0;
                return;
            end
            
            % Move towards next waypoint
            target = obj.path(obj.pathIndex, :);
            direction = target - obj.position;
            dist = norm(direction);
            
            if dist < obj.speed * dt
                % Reached waypoint
                obj.position = target;
                distance = dist;
                obj.pathIndex = obj.pathIndex + 1;
            else
                % Move towards waypoint
                direction = direction / dist;
                movement = direction * obj.speed * dt;
                obj.position = obj.position + movement;
                distance = norm(movement);
            end
        end
        
        function reached = reachedTarget(obj)
            reached = false;
            if ~isempty(obj.currentTask)
                dist = norm(obj.position - obj.currentTask.position);
                reached = (dist < 5);  % Within 5 meters
            end
        end
        
        function setReturnPath(obj, path)
            obj.path = path;
            obj.pathIndex = 1;
            obj.status = 'returning';
            obj.collectionTimer = 0;
        end
    end
end

%% ===================================================================
%  WASTE OBJECT CLASS
%% ===================================================================

classdef WasteObject < handle
    properties
        id
        position
        type
        size                  % meters
        detected = false
        collected = false
        detectionTime = 0
        collectionTime = 0
        detectedBy = 0
    end
    
    methods
        function obj = WasteObject(id)
            obj.id = id;
        end
    end
end

%% ===================================================================
%  CENTRAL CONTROL STATION CLASS
%% ===================================================================

classdef CentralControlStation < handle
    properties
        position
        detectionQueue = {}
        assignedTasks = {}
        status = 'operational'
    end
    
    methods
        function initialize(obj)
            obj.status = 'operational';
        end
        
        function receiveDetection(obj, detection)
            obj.detectionQueue{end+1} = detection;
        end
        
        function hasPending = hasPendingDetections(obj)
            hasPending = ~isempty(obj.detectionQueue);
        end
        
        function detection = getNextDetection(obj)
            if isempty(obj.detectionQueue)
                detection = [];
            else
                detection = obj.detectionQueue{1};
                obj.detectionQueue(1) = [];
                obj.assignedTasks{end+1} = detection;
            end
        end
        
        function requeueDetection(obj, detection)
            obj.detectionQueue{end+1} = detection;
        end
    end
end
