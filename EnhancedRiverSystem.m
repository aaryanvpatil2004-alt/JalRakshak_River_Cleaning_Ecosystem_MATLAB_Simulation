%% ===================================================================
%  ENHANCED JalRakshak System with Advanced Features
%  GPS Tracking, AI Detection, Water Quality Monitoring
%% ===================================================================

clear all; close all; clc;

fprintf('=============================================================\n');
fprintf('Enhanced JalRakshak - Advanced River Cleaning System\n');
fprintf('=============================================================\n\n');

% Run enhanced simulation
enhancedSim = EnhancedRiverSystem();
enhancedSim.runFullSimulation();

%% ===================================================================
%  ENHANCED SYSTEM CLASS
%% ===================================================================

classdef EnhancedRiverSystem < handle
    
    properties
        % Core components
        drones
        ufvs
        centralStation
        wasteObjects
        
        % Advanced features
        gpsTracker
        aiDetector
        waterQualitySensors
        alertSystem
        
        % Simulation parameters
        numDrones = 3
        numUFVs = 2
        numWaste = 20
        simulationTime = 400
        timeStep = 1
        currentTime = 0
        
        % River environment
        riverLength = 1500
        riverWidth = 250
        
        % Metrics
        metrics
        
        % Visualization
        mainFig
        dashboardFig
    end
    
    methods
        %% Constructor
        function obj = EnhancedRiverSystem()
            obj.metrics = struct();
            obj.metrics.detections = 0;
            obj.metrics.collections = 0;
            obj.metrics.falseAlarms = 0;
            obj.metrics.waterQualityAlerts = 0;
        end
        
        %% Run Full Simulation
        function runFullSimulation(obj)
            % Initialize all systems
            obj.initializeAllSystems();
            
            % Setup visualizations
            obj.setupDashboard();
            
            % Main simulation loop
            fprintf('\n--- Starting Enhanced Simulation ---\n\n');
            
            for t = 0:obj.timeStep:obj.simulationTime
                obj.currentTime = t;
                
                % Update all systems
                obj.updateDroneSystems();
                obj.updateCentralProcessing();
                obj.updateUFVOperations();
                obj.updateWaterQuality();
                obj.updateEnvironment();
                
                % Update visualizations
                if mod(t, 3) == 0
                    obj.updateAllVisualizations();
                end
                
                % Progress report
                if mod(t, 60) == 0
                    obj.printProgress();
                end
                
                % Check completion
                if obj.metrics.collections >= obj.numWaste
                    fprintf('\n✓ All waste collected successfully!\n');
                    break;
                end
                
                pause(0.02);
            end
            
            % Generate comprehensive report
            obj.generateComprehensiveReport();
        end
        
        %% Initialize All Systems
        function initializeAllSystems(obj)
            fprintf('Initializing enhanced systems...\n');
            
            % Initialize GPS Tracker
            obj.gpsTracker = GPSTracker();
            obj.gpsTracker.initialize();
            
            % Initialize AI Detector
            obj.aiDetector = AIWasteDetector();
            obj.aiDetector.initialize();
            
            % Initialize Alert System
            obj.alertSystem = AlertSystem();
            
            % Initialize Central Control Station
            obj.centralStation = EnhancedCCS();
            obj.centralStation.position = [obj.riverLength/2, -80];
            
            % Initialize Drones with AI cameras
            obj.initializeAdvancedDrones();
            
            % Initialize UFVs with sensors
            obj.initializeAdvancedUFVs();
            
            % Generate waste with realistic properties
            obj.generateRealisticWaste();
            
            % Setup water quality sensors
            obj.setupWaterQualitySensors();
            
            fprintf('All systems initialized successfully!\n');
        end
        
        %% Initialize Advanced Drones
        function initializeAdvancedDrones(obj)
            fprintf('Deploying %d AI-enabled UAVs...\n', obj.numDrones);
            
            obj.drones = AdvancedUAV.empty(obj.numDrones, 0);
            
            for i = 1:obj.numDrones
                obj.drones(i) = AdvancedUAV(i);
                
                % Position drones
                xPos = (i-1) * (obj.riverLength / (obj.numDrones-1));
                yPos = obj.riverWidth + 60;
                obj.drones(i).position = [xPos, yPos];
                obj.drones(i).homeBase = [xPos, yPos];
                
                % Configure AI camera
                obj.drones(i).configureAICamera(obj.aiDetector);
                
                % Set patrol parameters
                obj.drones(i).setPatrolZone([0, obj.riverLength, 0, obj.riverWidth]);
                
                % Register with GPS tracker
                obj.gpsTracker.registerDrone(obj.drones(i));
                
                fprintf('  UAV-%d: Position [%.1f, %.1f] | Detection Range: %.1fm\n', ...
                    i, xPos, yPos, obj.drones(i).detectionRange);
            end
        end
        
        %% Initialize Advanced UFVs
        function initializeAdvancedUFVs(obj)
            fprintf('Deploying %d sensor-equipped UFVs...\n', obj.numUFVs);
            
            obj.ufvs = AdvancedUFV.empty(obj.numUFVs, 0);
            
            for i = 1:obj.numUFVs
                obj.ufvs(i) = AdvancedUFV(i);
                
                % Docking stations
                xPos = 100 + (i-1) * 150;
                yPos = 60;
                obj.ufvs(i).position = [xPos, yPos];
                obj.ufvs(i).dockingStation = [xPos, yPos];
                
                % Configure sensors
                obj.ufvs(i).configureSensors();
                
                % Register with GPS tracker
                obj.gpsTracker.registerUFV(obj.ufvs(i));
                
                fprintf('  UFV-%d: Docking at [%.1f, %.1f] | Capacity: %.1f kg\n', ...
                    i, xPos, yPos, obj.ufvs(i).capacity);
            end
        end
        
        %% Generate Realistic Waste
        function generateRealisticWaste(obj)
            fprintf('Generating %d waste objects with AI classification...\n', obj.numWaste);
            
            obj.wasteObjects = AdvancedWaste.empty(obj.numWaste, 0);
            
            wasteTypes = {'Plastic_Bottle', 'Plastic_Bag', 'Food_Container', ...
                         'Paper', 'Metal_Can', 'Glass', 'Organic', 'Styrofoam'};
            
            for i = 1:obj.numWaste
                obj.wasteObjects(i) = AdvancedWaste(i);
                
                % Random position
                xPos = 50 + rand() * (obj.riverLength - 100);
                yPos = 30 + rand() * (obj.riverWidth - 60);
                obj.wasteObjects(i).position = [xPos, yPos];
                
                % Assign type and properties
                typeIdx = randi(length(wasteTypes));
                obj.wasteObjects(i).type = wasteTypes{typeIdx};
                obj.wasteObjects(i).size = 0.05 + rand() * 0.8;
                obj.wasteObjects(i).weight = obj.calculateWeight(wasteTypes{typeIdx}, ...
                    obj.wasteObjects(i).size);
                
                % Environmental impact score
                obj.wasteObjects(i).impactScore = obj.calculateImpact(wasteTypes{typeIdx});
            end
        end
        
        %% Calculate Waste Weight
        function weight = calculateWeight(~, type, size)
            densities = containers.Map(...
                {'Plastic_Bottle', 'Plastic_Bag', 'Food_Container', 'Paper', ...
                 'Metal_Can', 'Glass', 'Organic', 'Styrofoam'}, ...
                [0.3, 0.1, 0.5, 0.2, 1.5, 2.0, 0.8, 0.05]);
            
            if isKey(densities, type)
                weight = densities(type) * size^3;
            else
                weight = 0.5 * size^3;
            end
        end
        
        %% Calculate Environmental Impact
        function score = calculateImpact(~, type)
            impacts = containers.Map(...
                {'Plastic_Bottle', 'Plastic_Bag', 'Food_Container', 'Paper', ...
                 'Metal_Can', 'Glass', 'Organic', 'Styrofoam'}, ...
                [8, 9, 7, 4, 6, 5, 2, 10]);
            
            if isKey(impacts, type)
                score = impacts(type);
            else
                score = 5;
            end
        end
        
        %% Setup Water Quality Sensors
        function setupWaterQualitySensors(obj)
            obj.waterQualitySensors = WaterQualitySystem();
            obj.waterQualitySensors.initialize(obj.riverLength, obj.riverWidth);
        end
        
        %% Update Drone Systems
        function updateDroneSystems(obj)
            for i = 1:obj.numDrones
                % Update drone flight
                obj.drones(i).updateFlight(obj.timeStep);
                
                % Update GPS tracking
                obj.gpsTracker.updateDronePosition(i, obj.drones(i).position);
                
                % AI-based waste detection
                detections = obj.performAIDetection(obj.drones(i));
                
                % Send detections to CCS
                for j = 1:length(detections)
                    obj.sendEnhancedDetection(obj.drones(i), detections{j});
                end
                
                % Battery management
                if obj.drones(i).battery < 20
                    obj.alertSystem.generateAlert('LOW_BATTERY', i, 'UAV');
                end
            end
        end
        
        %% Perform AI Detection
        function detections = performAIDetection(obj, drone)
            detections = {};
            
            for i = 1:obj.numWaste
                if obj.wasteObjects(i).detected || obj.wasteObjects(i).collected
                    continue;
                end
                
                % Calculate distance
                dist = norm(drone.position - obj.wasteObjects(i).position);
                
                if dist <= drone.detectionRange
                    % AI classification with confidence
                    [classification, confidence] = obj.aiDetector.classifyWaste(...
                        obj.wasteObjects(i).type, obj.wasteObjects(i).size);
                    
                    if confidence >= 0.75  % Confidence threshold
                        obj.wasteObjects(i).detected = true;
                        obj.wasteObjects(i).aiConfidence = confidence;
                        obj.wasteObjects(i).detectionTime = obj.currentTime;
                        obj.metrics.detections = obj.metrics.detections + 1;
                        
                        % Create detection record
                        detection = struct();
                        detection.wasteID = i;
                        detection.position = obj.wasteObjects(i).position;
                        detection.gpsCoords = obj.gpsTracker.convertToGPS(obj.wasteObjects(i).position);
                        detection.type = classification;
                        detection.confidence = confidence;
                        detection.size = obj.wasteObjects(i).size;
                        detection.priority = obj.wasteObjects(i).impactScore;
                        detection.timestamp = obj.currentTime;
                        detection.imageData = sprintf('IMG_%d_%d.jpg', drone.id, i);
                        
                        detections{end+1} = detection;
                    else
                        obj.metrics.falseAlarms = obj.metrics.falseAlarms + 1;
                    end
                end
            end
        end
        
        %% Send Enhanced Detection
        function sendEnhancedDetection(obj, drone, detection)
            % Add drone info
            detection.droneID = drone.id;
            detection.droneGPS = obj.gpsTracker.getDroneGPS(drone.id);
            
            % Send to CCS
            obj.centralStation.receiveDetection(detection);
            
            fprintf('[T=%ds] 📷 UAV-%d detected %s (%.0f%% conf) at GPS [%.6f, %.6f]\n', ...
                obj.currentTime, drone.id, detection.type, detection.confidence*100, ...
                detection.gpsCoords(1), detection.gpsCoords(2));
        end
        
        %% Update Central Processing
        function updateCentralProcessing(obj)
            % Process detections with priority queue
            while obj.centralStation.hasPendingDetections()
                detection = obj.centralStation.getHighestPriorityDetection();
                
                % Find optimal UFV
                ufvIdx = obj.findOptimalUFV(detection.position);
                
                if ufvIdx > 0
                    % Calculate optimal path
                    path = obj.calculateOptimalPath(obj.ufvs(ufvIdx).position, ...
                        detection.position);
                    
                    % Assign task
                    obj.ufvs(ufvIdx).assignTask(detection, path);
                    
                    fprintf('[T=%ds] 🎯 CCS assigned UFV-%d to collect waste #%d\n', ...
                        obj.currentTime, ufvIdx, detection.wasteID);
                else
                    % Requeue
                    obj.centralStation.requeueDetection(detection);
                    break;
                end
            end
        end
        
        %% Find Optimal UFV
        function ufvIdx = findOptimalUFV(obj, targetPos)
            ufvIdx = 0;
            minCost = inf;
            
            for i = 1:obj.numUFVs
                if strcmp(obj.ufvs(i).status, 'idle')
                    % Calculate cost (distance + load)
                    dist = norm(obj.ufvs(i).position - targetPos);
                    loadFactor = obj.ufvs(i).currentLoad / obj.ufvs(i).capacity;
                    cost = dist * (1 + loadFactor);
                    
                    if cost < minCost
                        minCost = cost;
                        ufvIdx = i;
                    end
                end
            end
        end
        
        %% Calculate Optimal Path (A* algorithm)
        function path = calculateOptimalPath(obj, start, goal)
            % Simple implementation - in real system use full A*
            numWaypoints = 25;
            path = zeros(numWaypoints, 2);
            
            for i = 1:numWaypoints
                t = (i-1) / (numWaypoints-1);
                
                % Smooth interpolation
                path(i, :) = start + t * (goal - start);
                
                % Add slight curve to avoid obstacles
                midpoint = (start + goal) / 2;
                curvature = 0.1 * sin(t * pi) * norm(goal - start);
                perpendicular = [-sin(atan2(goal(2)-start(2), goal(1)-start(1))), ...
                                 cos(atan2(goal(2)-start(2), goal(1)-start(1)))];
                path(i, :) = path(i, :) + curvature * perpendicular;
            end
        end
        
        %% Update UFV Operations
        function updateUFVOperations(obj)
            for i = 1:obj.numUFVs
                switch obj.ufvs(i).status
                    case 'navigating'
                        % Navigate to target
                        obj.ufvs(i).navigate(obj.timeStep);
                        obj.gpsTracker.updateUFVPosition(i, obj.ufvs(i).position);
                        
                        % Check arrival
                        if obj.ufvs(i).hasArrived()
                            obj.ufvs(i).status = 'collecting';
                            fprintf('[T=%ds] 🚢 UFV-%d arrived at collection point\n', ...
                                obj.currentTime, i);
                        end
                        
                    case 'collecting'
                        % Collect waste
                        obj.ufvs(i).collectionTimer = obj.ufvs(i).collectionTimer + obj.timeStep;
                        
                        if obj.ufvs(i).collectionTimer >= obj.ufvs(i).collectionTime
                            % Collection complete
                            wasteIdx = obj.ufvs(i).currentTask.wasteID;
                            obj.wasteObjects(wasteIdx).collected = true;
                            obj.wasteObjects(wasteIdx).collectionTime = obj.currentTime;
                            
                            % Update UFV load
                            obj.ufvs(i).currentLoad = obj.ufvs(i).currentLoad + ...
                                obj.wasteObjects(wasteIdx).weight;
                            
                            obj.metrics.collections = obj.metrics.collections + 1;
                            
                            fprintf('[T=%ds] ♻️  UFV-%d collected %s (%.2f kg)\n', ...
                                obj.currentTime, i, obj.wasteObjects(wasteIdx).type, ...
                                obj.wasteObjects(wasteIdx).weight);
                            
                            % Return to dock
                            returnPath = obj.calculateOptimalPath(obj.ufvs(i).position, ...
                                obj.ufvs(i).dockingStation);
                            obj.ufvs(i).returnToDock(returnPath);
                        end
                        
                    case 'returning'
                        % Return to dock
                        obj.ufvs(i).navigate(obj.timeStep);
                        obj.gpsTracker.updateUFVPosition(i, obj.ufvs(i).position);
                        
                        if norm(obj.ufvs(i).position - obj.ufvs(i).dockingStation) < 3
                            obj.ufvs(i).status = 'idle';
                            obj.ufvs(i).currentLoad = 0;  % Unload
                            fprintf('[T=%ds] 🏠 UFV-%d returned to dock\n', obj.currentTime, i);
                        end
                end
                
                % Monitor water quality while operating
                if strcmp(obj.ufvs(i).status, 'navigating') || ...
                   strcmp(obj.ufvs(i).status, 'collecting')
                    obj.ufvs(i).measureWaterQuality(obj.waterQualitySensors);
                end
            end
        end
        
        %% Update Water Quality
        function updateWaterQuality(obj)
            % Simulate water quality changes
            obj.waterQualitySensors.updateReadings(obj.currentTime);
            
            % Check for alerts
            alerts = obj.waterQualitySensors.checkThresholds();
            
            for i = 1:length(alerts)
                obj.alertSystem.generateAlert('WATER_QUALITY', 0, alerts{i});
                obj.metrics.waterQualityAlerts = obj.metrics.waterQualityAlerts + 1;
            end
        end
        
        %% Update Environment
        function updateEnvironment(obj)
            % Simulate waste drift
            flowSpeed = 0.3;
            
            for i = 1:obj.numWaste
                if ~obj.wasteObjects(i).collected
                    obj.wasteObjects(i).position(1) = obj.wasteObjects(i).position(1) + ...
                        flowSpeed * obj.timeStep;
                    
                    % Wrap around
                    if obj.wasteObjects(i).position(1) > obj.riverLength
                        obj.wasteObjects(i).position(1) = 0;
                    end
                end
            end
        end
        
        %% Setup Dashboard
        function setupDashboard(obj)
            % Main operational view
            obj.mainFig = figure('Name', 'JalRakshak Operations Dashboard', ...
                'Position', [50 50 1600 900], 'Color', 'w');
            
            % River map view
            subplot(2, 3, [1 2 4 5]);
            obj.visualizeRiverOperations();
            
            % Metrics panels
            subplot(2, 3, 3);
            axis off;
            title('System Metrics', 'FontSize', 14, 'FontWeight', 'bold');
            
            subplot(2, 3, 6);
            axis off;
            title('Water Quality', 'FontSize', 14, 'FontWeight', 'bold');
        end
        
        %% Visualize River Operations
        function visualizeRiverOperations(obj)
            hold on; grid on; axis equal;
            
            % Draw river
            fill([0 obj.riverLength obj.riverLength 0], ...
                 [0 0 obj.riverWidth obj.riverWidth], ...
                 [0.6 0.8 1.0], 'EdgeColor', 'b', 'LineWidth', 2);
            
            % Riverbanks
            plot([0 obj.riverLength], [0 0], 'Color', [0.3 0.5 0.2], 'LineWidth', 4);
            plot([0 obj.riverLength], [obj.riverWidth obj.riverWidth], ...
                'Color', [0.3 0.5 0.2], 'LineWidth', 4);
            
            xlabel('Distance (m)', 'FontSize', 12);
            ylabel('Width (m)', 'FontSize', 12);
            title('Real-Time River Monitoring', 'FontSize', 14, 'FontWeight', 'bold');
            
            xlim([-100 obj.riverLength + 100]);
            ylim([-150 obj.riverWidth + 100]);
        end
        
        %% Update All Visualizations
        function updateAllVisualizations(obj)
            % Update main operational view
            figure(obj.mainFig);
            
            subplot(2, 3, [1 2 4 5]);
            cla; hold on;
            obj.visualizeRiverOperations();
            
            % Plot drones
            for i = 1:obj.numDrones
                plot(obj.drones(i).position(1), obj.drones(i).position(2), ...
                    '^', 'MarkerSize', 14, 'MarkerFaceColor', [0 0.3 0.9], ...
                    'MarkerEdgeColor', 'k', 'LineWidth', 2);
                text(obj.drones(i).position(1), obj.drones(i).position(2)+15, ...
                    sprintf('UAV-%d', i), 'FontSize', 9, 'HorizontalAlignment', 'center');
            end
            
            % Plot UFVs with paths
            for i = 1:obj.numUFVs
                plot(obj.ufvs(i).position(1), obj.ufvs(i).position(2), ...
                    's', 'MarkerSize', 16, 'MarkerFaceColor', [0 0.6 0.3], ...
                    'MarkerEdgeColor', 'k', 'LineWidth', 2);
                
                if ~isempty(obj.ufvs(i).path) && strcmp(obj.ufvs(i).status, 'navigating')
                    plot(obj.ufvs(i).path(:,1), obj.ufvs(i).path(:,2), ...
                        '--', 'Color', [0 0.6 0.3], 'LineWidth', 2);
                end
            end
            
            % Plot waste
            for i = 1:obj.numWaste
                if obj.wasteObjects(i).collected
                    continue;
                end
                
                if obj.wasteObjects(i).detected
                    color = [1 0.6 0];
                else
                    color = [0.9 0 0];
                end
                
                plot(obj.wasteObjects(i).position(1), obj.wasteObjects(i).position(2), ...
                    'o', 'MarkerSize', 6 + obj.wasteObjects(i).impactScore, ...
                    'MarkerFaceColor', color, 'MarkerEdgeColor', 'k');
            end
            
            % Plot CCS
            plot(obj.centralStation.position(1), obj.centralStation.position(2), ...
                'p', 'MarkerSize', 24, 'MarkerFaceColor', [1 0.8 0], ...
                'MarkerEdgeColor', 'k', 'LineWidth', 2);
            
            % Update metrics
            subplot(2, 3, 3);
            cla; axis off;
            
            metricsText = {
                sprintf('\\bf\\fontsize{12}Time: %d/%d s', obj.currentTime, obj.simulationTime), '';
                sprintf('\\bf Waste Status:');
                sprintf('  Total: %d', obj.numWaste);
                sprintf('  Detected: %d', obj.metrics.detections);
                sprintf('  Collected: %d', obj.metrics.collections);
                sprintf('  Remaining: %d', obj.numWaste - obj.metrics.collections), '';
                sprintf('\\bf UAV Fleet:');
            };
            
            for i = 1:obj.numDrones
                metricsText{end+1} = sprintf('  UAV-%d: %.0f%% batt', ...
                    i, obj.drones(i).battery);
            end
            
            metricsText{end+1} = '';
            metricsText{end+1} = '\bf UFV Fleet:';
            
            for i = 1:obj.numUFVs
                metricsText{end+1} = sprintf('  UFV-%d: %s', i, obj.ufvs(i).status);
            end
            
            text(0.1, 0.95, metricsText, 'Units', 'normalized', ...
                'VerticalAlignment', 'top', 'FontSize', 10, 'FontName', 'Courier');
            
            % Update water quality
            subplot(2, 3, 6);
            cla; axis off;
            
            wqData = obj.waterQualitySensors.getLatestReadings();
            
            wqText = {
                sprintf('\\bf pH: %.2f', wqData.pH);
                sprintf('\\bf Turbidity: %.1f NTU', wqData.turbidity);
                sprintf('\\bf Temperature: %.1f°C', wqData.temperature);
                sprintf('\\bf DO: %.2f mg/L', wqData.dissolvedOxygen), '';
                sprintf('\\bf Alerts: %d', obj.metrics.waterQualityAlerts);
            };
            
            text(0.1, 0.9, wqText, 'Units', 'normalized', ...
                'VerticalAlignment', 'top', 'FontSize', 11, 'FontName', 'Courier');
            
            drawnow;
        end
        
        %% Print Progress
        function printProgress(obj)
            fprintf('\n--- Progress Report [T=%ds] ---\n', obj.currentTime);
            fprintf('Detected: %d | Collected: %d | Remaining: %d\n', ...
                obj.metrics.detections, obj.metrics.collections, ...
                obj.numWaste - obj.metrics.collections);
        end
        
        %% Generate Comprehensive Report
        function generateComprehensiveReport(obj)
            fprintf('\n');
            fprintf('=========================================================\n');
            fprintf('    JALRAKSHAK COMPREHENSIVE PERFORMANCE REPORT\n');
            fprintf('=========================================================\n\n');
            
            fprintf('SIMULATION SUMMARY:\n');
            fprintf('  Duration: %d seconds\n', obj.currentTime);
            fprintf('  Fleet: %d UAVs, %d UFVs\n\n', obj.numDrones, obj.numUFVs);
            
            fprintf('WASTE MANAGEMENT:\n');
            fprintf('  Total Waste: %d objects\n', obj.numWaste);
            fprintf('  Detected: %d (%.1f%%)\n', obj.metrics.detections, ...
                100*obj.metrics.detections/obj.numWaste);
            fprintf('  Collected: %d (%.1f%%)\n', obj.metrics.collections, ...
                100*obj.metrics.collections/obj.numWaste);
            fprintf('  AI False Alarms: %d\n\n', obj.metrics.falseAlarms);
            
            fprintf('SYSTEM PERFORMANCE:\n');
            if obj.metrics.detections > 0
                efficiency = (obj.metrics.collections / obj.metrics.detections) * 100;
                fprintf('  Collection Efficiency: %.1f%%\n', efficiency);
            end
            
            totalWeight = sum([obj.wasteObjects([obj.wasteObjects.collected]).weight]);
            fprintf('  Total Waste Collected: %.2f kg\n', totalWeight);
            fprintf('  Water Quality Alerts: %d\n\n', obj.metrics.waterQualityAlerts);
            
            fprintf('=========================================================\n');
        end
    end
end

%% ===================================================================
%  SUPPORTING CLASSES
%% ===================================================================

classdef AdvancedUAV < handle
    properties
        id; position; homeBase; status = 'patrolling';
        speed = 18.0; detectionRange = 100; battery = 100;
        aiCamera; patrolPath; pathIndex = 1;
    end
    
    methods
        function obj = AdvancedUAV(id)
            obj.id = id;
        end
        
        function configureAICamera(obj, aiDetector)
            obj.aiCamera = aiDetector;
        end
        
        function setPatrolZone(obj, bounds)
            numPoints = 60;
            obj.patrolPath = zeros(numPoints, 2);
            for i = 1:numPoints
                x = bounds(1) + (bounds(2)-bounds(1)) * (i-1)/(numPoints-1);
                y = (bounds(3)+bounds(4))/2 + 60*sin(i*2*pi/12);
                obj.patrolPath(i,:) = [x, y];
            end
        end
        
        function updateFlight(obj, dt)
            if isempty(obj.patrolPath), return; end
            target = obj.patrolPath(obj.pathIndex,:);
            dir = target - obj.position;
            dist = norm(dir);
            if dist < obj.speed * dt
                obj.pathIndex = mod(obj.pathIndex, size(obj.patrolPath,1)) + 1;
            else
                obj.position = obj.position + (dir/dist) * obj.speed * dt;
            end
            obj.battery = max(0, obj.battery - 0.008*dt);
        end
    end
end

classdef AdvancedUFV < handle
    properties
        id; position; dockingStation; status = 'idle';
        speed = 3.5; capacity = 60; currentLoad = 0;
        path; pathIndex = 1; currentTask;
        collectionTime = 12; collectionTimer = 0;
        sensors;
    end
    
    methods
        function obj = AdvancedUFV(id)
            obj.id = id;
        end
        
        function configureSensors(obj)
            obj.sensors.pH = true;
            obj.sensors.turbidity = true;
            obj.sensors.temperature = true;
        end
        
        function assignTask(obj, task, path)
            obj.currentTask = task;
            obj.path = path;
            obj.pathIndex = 1;
            obj.status = 'navigating';
            obj.collectionTimer = 0;
        end
        
        function navigate(obj, dt)
            if isempty(obj.path) || obj.pathIndex > size(obj.path,1), return; end
            target = obj.path(obj.pathIndex,:);
            dir = target - obj.position;
            dist = norm(dir);
            if dist < obj.speed * dt
                obj.position = target;
                obj.pathIndex = obj.pathIndex + 1;
            else
                obj.position = obj.position + (dir/dist) * obj.speed * dt;
            end
        end
        
        function arrived = hasArrived(obj)
            arrived = ~isempty(obj.currentTask) && ...
                norm(obj.position - obj.currentTask.position) < 6;
        end
        
        function returnToDock(obj, path)
            obj.path = path;
            obj.pathIndex = 1;
            obj.status = 'returning';
        end
        
        function measureWaterQuality(~, ~)
            % Placeholder for water quality measurement
        end
    end
end

classdef AdvancedWaste < handle
    properties
        id; position; type; size; weight; impactScore;
        detected = false; collected = false;
        aiConfidence = 0; detectionTime = 0; collectionTime = 0;
    end
    
    methods
        function obj = AdvancedWaste(id)
            obj.id = id;
        end
    end
end

classdef GPSTracker < handle
    properties
        drones = struct('id', {}, 'position', {}, 'gps', {});
        ufvs = struct('id', {}, 'position', {}, 'gps', {});
        baseLatitude = 18.5204;  % Example: Pune coordinates
        baseLongitude = 73.8567;
    end
    
    methods
        function initialize(obj)
            fprintf('GPS Tracker initialized\n');
        end
        
        function registerDrone(obj, drone)
            obj.drones(end+1).id = drone.id;
        end
        
        function registerUFV(obj, ufv)
            obj.ufvs(end+1).id = ufv.id;
        end
        
        function updateDronePosition(obj, id, pos)
            obj.drones(id).position = pos;
            obj.drones(id).gps = obj.convertToGPS(pos);
        end
        
        function updateUFVPosition(obj, id, pos)
            obj.ufvs(id).position = pos;
            obj.ufvs(id).gps = obj.convertToGPS(pos);
        end
        
        function gps = convertToGPS(obj, pos)
            % Convert local coordinates to GPS (simplified)
            gps = [obj.baseLatitude + pos(2)/111000, ...
                   obj.baseLongitude + pos(1)/(111000*cos(obj.baseLatitude*pi/180))];
        end
        
        function gps = getDroneGPS(obj, id)
            gps = obj.drones(id).gps;
        end
    end
end

classdef AIWasteDetector < handle
    properties
        model = 'CNN_WasteNet_v2';
        accuracy = 0.92;
    end
    
    methods
        function initialize(obj)
            fprintf('AI Waste Detector initialized: %s (%.0f%% accuracy)\n', ...
                obj.model, obj.accuracy*100);
        end
        
        function [type, confidence] = classifyWaste(obj, actualType, size)
            % Simulate AI classification with some uncertainty
            baseConfidence = obj.accuracy;
            sizeConfidence = min(1, size / 0.3);  % Larger = easier to detect
            confidence = baseConfidence * (0.7 + 0.3*sizeConfidence) + randn()*0.05;
            confidence = max(0.5, min(0.99, confidence));
            type = actualType;
        end
    end
end

classdef EnhancedCCS < handle
    properties
        position;
        detectionQueue = {};
        priorityQueue = [];
    end
    
    methods
        function receiveDetection(obj, detection)
            obj.detectionQueue{end+1} = detection;
            obj.priorityQueue(end+1) = detection.priority;
        end
        
        function has = hasPendingDetections(obj)
            has = ~isempty(obj.detectionQueue);
        end
        
        function detection = getHighestPriorityDetection(obj)
            if isempty(obj.detectionQueue)
                detection = [];
                return;
            end
            [~, idx] = max(obj.priorityQueue);
            detection = obj.detectionQueue{idx};
            obj.detectionQueue(idx) = [];
            obj.priorityQueue(idx) = [];
        end
        
        function requeueDetection(obj, detection)
            obj.detectionQueue{end+1} = detection;
            obj.priorityQueue(end+1) = detection.priority;
        end
    end
end

classdef WaterQualitySystem < handle
    properties
        readings = struct('pH', 7.2, 'turbidity', 15, 'temperature', 22, 'dissolvedOxygen', 6.5);
    end
    
    methods
        function initialize(~, ~, ~)
            % Initialize water quality monitoring
        end
        
        function updateReadings(obj, time)
            obj.readings.pH = 7.0 + 0.5*sin(time/100) + randn()*0.1;
            obj.readings.turbidity = 12 + 8*sin(time/80) + randn()*2;
            obj.readings.temperature = 22 + 3*sin(time/150) + randn()*0.5;
            obj.readings.dissolvedOxygen = 6.0 + 1.5*sin(time/120) + randn()*0.3;
        end
        
        function alerts = checkThresholds(obj)
            alerts = {};
            if obj.readings.pH < 6.5 || obj.readings.pH > 8.5
                alerts{end+1} = 'pH out of range';
            end
            if obj.readings.turbidity > 25
                alerts{end+1} = 'High turbidity';
            end
        end
        
        function data = getLatestReadings(obj)
            data = obj.readings;
        end
    end
end

classdef AlertSystem < handle
    methods
        function generateAlert(~, type, id, details)
            fprintf('⚠️  ALERT [%s]: Unit %d - %s\n', type, id, details);
        end
    end
end
