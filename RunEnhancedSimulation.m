%% ===================================================================
%  Quick Start Script - Enhanced JalRakshak Simulation
%  Advanced features: GPS, AI Detection, Water Quality Monitoring
%% ===================================================================

clear all; close all; clc;

fprintf('╔═══════════════════════════════════════════════════════════╗\n');
fprintf('║   JalRakshak - Enhanced River Cleaning System            ║\n');
fprintf('║   AI Detection • GPS Tracking • Water Quality Sensors    ║\n');
fprintf('╚═══════════════════════════════════════════════════════════╝\n\n');

%% Feature Selection
fprintf('Select features to enable:\n\n');
fprintf('  [1] Full Simulation (All features enabled)\n');
fprintf('  [2] Detection Focus (UAV + AI only)\n');
fprintf('  [3] Water Quality Focus (UFV + Sensors)\n');
fprintf('  [4] Custom Configuration\n\n');

mode = input('Select mode (1-4) [default: 1]: ', 's');
if isempty(mode)
    mode = '1';
end

%% Configuration based on mode
config = struct();

switch mode
    case '1'
        % Full simulation
        fprintf('\n✓ Full Simulation Mode\n');
        config.numDrones = 3;
        config.numUFVs = 2;
        config.numWaste = 20;
        config.simTime = 400;
        config.enableGPS = true;
        config.enableAI = true;
        config.enableWaterQuality = true;
        config.enableAlerts = true;
        
    case '2'
        % Detection focus
        fprintf('\n✓ Detection Focus Mode\n');
        config.numDrones = 5;
        config.numUFVs = 2;
        config.numWaste = 25;
        config.simTime = 300;
        config.enableGPS = true;
        config.enableAI = true;
        config.enableWaterQuality = false;
        config.enableAlerts = true;
        
    case '3'
        % Water quality focus
        fprintf('\n✓ Water Quality Focus Mode\n');
        config.numDrones = 2;
        config.numUFVs = 4;
        config.numWaste = 15;
        config.simTime = 400;
        config.enableGPS = true;
        config.enableAI = false;
        config.enableWaterQuality = true;
        config.enableAlerts = true;
        
    case '4'
        % Custom
        fprintf('\n✓ Custom Configuration Mode\n');
        config.numDrones = input('Number of UAVs (1-7): ');
        config.numUFVs = input('Number of UFVs (1-5): ');
        config.numWaste = input('Number of waste objects (5-50): ');
        config.simTime = input('Simulation time (100-600 sec): ');
        config.enableGPS = true;
        config.enableAI = true;
        config.enableWaterQuality = true;
        config.enableAlerts = true;
        
    otherwise
        fprintf('\n⚠ Invalid selection. Using defaults.\n');
        config.numDrones = 3;
        config.numUFVs = 2;
        config.numWaste = 20;
        config.simTime = 400;
        config.enableGPS = true;
        config.enableAI = true;
        config.enableWaterQuality = true;
        config.enableAlerts = true;
end

fprintf('\nConfiguration Summary:\n');
fprintf('  • UAVs: %d (with AI cameras)\n', config.numDrones);
fprintf('  • UFVs: %d (with sensors)\n', config.numUFVs);
fprintf('  • Waste Objects: %d\n', config.numWaste);
fprintf('  • Duration: %d seconds\n', config.simTime);
fprintf('  • GPS Tracking: %s\n', boolToStr(config.enableGPS));
fprintf('  • AI Detection: %s\n', boolToStr(config.enableAI));
fprintf('  • Water Quality: %s\n', boolToStr(config.enableWaterQuality));
fprintf('  • Alert System: %s\n\n', boolToStr(config.enableAlerts));

%% Confirm start
fprintf('Press Enter to start simulation (or Ctrl+C to cancel)...');
pause;
fprintf('\n');

%% Run Enhanced Simulation
fprintf('═══════════════════════════════════════════════════════════\n');
fprintf('  Initializing Enhanced JalRakshak System...\n');
fprintf('═══════════════════════════════════════════════════════════\n\n');

try
    % Create enhanced simulation
    enhancedSim = EnhancedRiverSystem();
    
    % Apply configuration
    enhancedSim.numDrones = config.numDrones;
    enhancedSim.numUFVs = config.numUFVs;
    enhancedSim.numWaste = config.numWaste;
    enhancedSim.simulationTime = config.simTime;
    
    % Run simulation
    enhancedSim.runFullSimulation();
    
    % Additional analytics
    fprintf('\n═══════════════════════════════════════════════════════════\n');
    fprintf('  Generating Advanced Analytics...\n');
    fprintf('═══════════════════════════════════════════════════════════\n\n');
    
    % Performance analysis
    analyzePerformance(enhancedSim);
    
    % Save results
    fprintf('\n');
    saveResults = input('Save enhanced results? (Y/n): ', 's');
    if isempty(saveResults) || strcmpi(saveResults, 'y')
        timestamp = datestr(now, 'yyyy-mm-dd_HH-MM-SS');
        filename = sprintf('EnhancedResults_%s.mat', timestamp);
        save(filename, 'enhancedSim', 'config');
        fprintf('✓ Results saved to: %s\n', filename);
        
        % Save report as text
        reportFile = sprintf('Report_%s.txt', timestamp);
        diary(reportFile);
        enhancedSim.generateComprehensiveReport();
        diary off;
        fprintf('✓ Report saved to: %s\n', reportFile);
    end
    
    fprintf('\n');
    fprintf('╔═══════════════════════════════════════════════════════════╗\n');
    fprintf('║     Enhanced Simulation Completed Successfully!          ║\n');
    fprintf('╚═══════════════════════════════════════════════════════════╝\n\n');
    
catch ME
    fprintf('\n❌ Error in enhanced simulation:\n');
    fprintf('   %s\n\n', ME.message);
    for i = 1:min(3, length(ME.stack))
        fprintf('   %s (line %d)\n', ME.stack(i).name, ME.stack(i).line);
    end
end

%% Post-Simulation Menu
fprintf('What would you like to do next?\n\n');
fprintf('  [1] Run another simulation\n');
fprintf('  [2] Compare with basic simulation\n');
fprintf('  [3] Export data for analysis\n');
fprintf('  [4] Exit\n\n');

nextAction = input('Select option (1-4): ', 's');

switch nextAction
    case '1'
        fprintf('\nRestarting enhanced simulation...\n\n');
        RunEnhancedSimulation;
        
    case '2'
        fprintf('\nRunning basic simulation for comparison...\n\n');
        RunBasicSimulation;
        
    case '3'
        fprintf('\nExporting data...\n');
        exportData(enhancedSim);
        
    case '4'
        fprintf('\nThank you for using JalRakshak Enhanced Simulation!\n');
        
    otherwise
        fprintf('\nInvalid option. Exiting.\n');
end

%% Helper Functions

function str = boolToStr(value)
    if value
        str = '✓ Enabled';
    else
        str = '✗ Disabled';
    end
end

function analyzePerformance(sim)
    fprintf('Advanced Performance Metrics:\n\n');
    
    % Efficiency analysis
    if sim.metrics.detections > 0
        detectionEfficiency = (sim.metrics.detections / sim.numWaste) * 100;
        fprintf('  Detection Efficiency: %.1f%%\n', detectionEfficiency);
        
        if sim.metrics.collections > 0
            collectionEfficiency = (sim.metrics.collections / sim.metrics.detections) * 100;
            fprintf('  Collection Efficiency: %.1f%%\n', collectionEfficiency);
            
            overallEfficiency = (sim.metrics.collections / sim.numWaste) * 100;
            fprintf('  Overall System Efficiency: %.1f%%\n', overallEfficiency);
        end
    end
    
    % Time metrics
    if sim.metrics.collections > 0
        avgTimePerCollection = sim.currentTime / sim.metrics.collections;
        fprintf('\n  Average Time per Collection: %.1f seconds\n', avgTimePerCollection);
    end
    
    % AI performance
    if sim.metrics.detections + sim.metrics.falseAlarms > 0
        aiAccuracy = (sim.metrics.detections / (sim.metrics.detections + sim.metrics.falseAlarms)) * 100;
        fprintf('  AI Detection Accuracy: %.1f%%\n', aiAccuracy);
    end
    
    fprintf('\n');
end

function exportData(sim)
    timestamp = datestr(now, 'yyyy-mm-dd_HH-MM-SS');
    
    % Export to CSV
    filename = sprintf('SimulationData_%s.csv', timestamp);
    
    % Create data table
    data = {
        'Metric', 'Value';
        'Total Drones', sim.numDrones;
        'Total UFVs', sim.numUFVs;
        'Total Waste', sim.numWaste;
        'Detected Waste', sim.metrics.detections;
        'Collected Waste', sim.metrics.collections;
        'False Alarms', sim.metrics.falseAlarms;
        'Water Quality Alerts', sim.metrics.waterQualityAlerts;
        'Simulation Time', sim.currentTime;
    };
    
    % Write to CSV
    fid = fopen(filename, 'w');
    for i = 1:size(data, 1)
        fprintf(fid, '%s,%s\n', data{i,1}, num2str(data{i,2}));
    end
    fclose(fid);
    
    fprintf('✓ Data exported to: %s\n', filename);
end
