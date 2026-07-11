%% ===================================================================
%  JalRakshak System - Comprehensive Feature Demonstration
%  This script demonstrates all capabilities of the simulation
%% ===================================================================

clear all; close all; clc;

fprintf('\n');
fprintf('╔═══════════════════════════════════════════════════════════════╗\n');
fprintf('║                  JALRAKSHAK SYSTEM DEMO                       ║\n');
fprintf('║          Comprehensive Feature Demonstration                  ║\n');
fprintf('╚═══════════════════════════════════════════════════════════════╝\n\n');

%% Demo Menu
fprintf('Select demonstration scenario:\n\n');
fprintf('  [1] Quick Demo (2 min) - Basic features\n');
fprintf('  [2] Standard Demo (5 min) - Most features\n');
fprintf('  [3] Full Demo (10 min) - All features\n');
fprintf('  [4] Comparison Demo - Basic vs Enhanced\n');
fprintf('  [5] Stress Test - High load scenario\n');
fprintf('  [6] Custom Scenario Builder\n\n');

choice = input('Select scenario (1-6) [default: 2]: ', 's');
if isempty(choice)
    choice = '2';
end

fprintf('\n');

%% Run Selected Demo
switch choice
    case '1'
        runQuickDemo();
    case '2'
        runStandardDemo();
    case '3'
        runFullDemo();
    case '4'
        runComparisonDemo();
    case '5'
        runStressTest();
    case '6'
        runCustomScenario();
    otherwise
        fprintf('Invalid choice. Running standard demo...\n\n');
        runStandardDemo();
end

fprintf('\n');
fprintf('╔═══════════════════════════════════════════════════════════════╗\n');
fprintf('║                   Demo Completed!                             ║\n');
fprintf('╚═══════════════════════════════════════════════════════════════╝\n\n');

%% Demo Functions

function runQuickDemo()
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  QUICK DEMO - Basic River Cleaning Operation (120 seconds)\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('Scenario: Small river section with basic waste detection\n');
    fprintf('Fleet: 2 UAVs, 1 UFV\n');
    fprintf('Objective: Demonstrate basic detection and collection\n\n');
    
    sim = RiverCleaningSimulation();
    sim.numDrones = 2;
    sim.numUFVs = 1;
    sim.numWaste = 8;
    sim.simulationTime = 120;
    
    sim.initializeSystem();
    sim.runSimulation();
    sim.generateReport();
end

function runStandardDemo()
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  STANDARD DEMO - Enhanced Features (300 seconds)\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('Scenario: Medium river with AI detection and water monitoring\n');
    fprintf('Fleet: 3 UAVs, 2 UFVs\n');
    fprintf('Features: GPS tracking, AI classification, water sensors\n\n');
    
    enhancedSim = EnhancedRiverSystem();
    enhancedSim.numDrones = 3;
    enhancedSim.numUFVs = 2;
    enhancedSim.numWaste = 15;
    enhancedSim.simulationTime = 300;
    
    enhancedSim.runFullSimulation();
end

function runFullDemo()
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  FULL DEMO - All Features (600 seconds)\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('Scenario: Large river with complete system deployment\n');
    fprintf('Fleet: 4 UAVs, 3 UFVs\n');
    fprintf('Features: All AI, GPS, water quality, alerts, optimization\n\n');
    
    enhancedSim = EnhancedRiverSystem();
    enhancedSim.numDrones = 4;
    enhancedSim.numUFVs = 3;
    enhancedSim.numWaste = 25;
    enhancedSim.simulationTime = 600;
    enhancedSim.riverLength = 2000;
    enhancedSim.riverWidth = 300;
    
    enhancedSim.runFullSimulation();
    
    % Additional visualization
    generatePerformanceCharts(enhancedSim);
end

function runComparisonDemo()
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  COMPARISON DEMO - Basic vs Enhanced System\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('Running identical scenarios with both systems...\n\n');
    
    % Common parameters
    numDrones = 3;
    numUFVs = 2;
    numWaste = 12;
    simTime = 200;
    
    % Run basic simulation
    fprintf('--- Running Basic System ---\n');
    basicSim = RiverCleaningSimulation();
    basicSim.numDrones = numDrones;
    basicSim.numUFVs = numUFVs;
    basicSim.numWaste = numWaste;
    basicSim.simulationTime = simTime;
    
    basicSim.initializeSystem();
    basicSim.runSimulation();
    
    % Run enhanced simulation
    fprintf('\n--- Running Enhanced System ---\n');
    enhancedSim = EnhancedRiverSystem();
    enhancedSim.numDrones = numDrones;
    enhancedSim.numUFVs = numUFVs;
    enhancedSim.numWaste = numWaste;
    enhancedSim.simulationTime = simTime;
    
    enhancedSim.runFullSimulation();
    
    % Compare results
    fprintf('\n');
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  COMPARISON RESULTS\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('%-30s | %-12s | %-12s\n', 'Metric', 'Basic', 'Enhanced');
    fprintf('─────────────────────────────────────────────────────────────\n');
    fprintf('%-30s | %-12d | %-12d\n', 'Waste Detected', ...
        basicSim.detectedWasteCount, enhancedSim.metrics.detections);
    fprintf('%-30s | %-12d | %-12d\n', 'Waste Collected', ...
        basicSim.collectedWasteCount, enhancedSim.metrics.collections);
    fprintf('%-30s | %-12s | %-12d\n', 'False Alarms', ...
        'N/A', enhancedSim.metrics.falseAlarms);
    fprintf('%-30s | %-12s | %-12d\n', 'Water Quality Alerts', ...
        'N/A', enhancedSim.metrics.waterQualityAlerts);
    fprintf('\n');
end

function runStressTest()
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  STRESS TEST - High Load Scenario\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('Scenario: Extremely polluted river section\n');
    fprintf('Fleet: 5 UAVs, 4 UFVs (maximum deployment)\n');
    fprintf('Challenge: 40 waste objects in 400 seconds\n\n');
    
    fprintf('⚠ Warning: This test requires significant computational resources\n');
    proceed = input('Continue? (y/N): ', 's');
    
    if strcmpi(proceed, 'y')
        enhancedSim = EnhancedRiverSystem();
        enhancedSim.numDrones = 5;
        enhancedSim.numUFVs = 4;
        enhancedSim.numWaste = 40;
        enhancedSim.simulationTime = 400;
        
        enhancedSim.runFullSimulation();
        
        % Stress test analysis
        fprintf('\n--- Stress Test Analysis ---\n');
        fprintf('System handled %.1f%% of waste load\n', ...
            100 * enhancedSim.metrics.collections / enhancedSim.numWaste);
        fprintf('Peak efficiency: %.1f waste/minute\n', ...
            enhancedSim.metrics.collections / (enhancedSim.currentTime/60));
    else
        fprintf('Stress test cancelled.\n');
    end
end

function runCustomScenario()
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  CUSTOM SCENARIO BUILDER\n');
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    fprintf('Build your custom simulation scenario:\n\n');
    
    % Scenario name
    scenarioName = input('Scenario name: ', 's');
    if isempty(scenarioName)
        scenarioName = 'Custom Scenario';
    end
    
    fprintf('\n--- Fleet Configuration ---\n');
    numDrones = input('Number of UAVs (1-7): ');
    numUFVs = input('Number of UFVs (1-5): ');
    
    fprintf('\n--- Environment Configuration ---\n');
    numWaste = input('Number of waste objects (5-50): ');
    riverLength = input('River length in meters (500-3000): ');
    
    fprintf('\n--- Simulation Parameters ---\n');
    simTime = input('Simulation duration in seconds (100-800): ');
    
    fprintf('\n--- Feature Selection ---\n');
    useEnhanced = input('Use enhanced features? (Y/n): ', 's');
    
    fprintf('\n');
    fprintf('═══════════════════════════════════════════════════════════════\n');
    fprintf('  %s\n', upper(scenarioName));
    fprintf('═══════════════════════════════════════════════════════════════\n\n');
    
    if isempty(useEnhanced) || strcmpi(useEnhanced, 'y')
        % Enhanced simulation
        sim = EnhancedRiverSystem();
        sim.numDrones = numDrones;
        sim.numUFVs = numUFVs;
        sim.numWaste = numWaste;
        sim.simulationTime = simTime;
        sim.riverLength = riverLength;
        
        sim.runFullSimulation();
    else
        % Basic simulation
        sim = RiverCleaningSimulation();
        sim.numDrones = numDrones;
        sim.numUFVs = numUFVs;
        sim.numWaste = numWaste;
        sim.simulationTime = simTime;
        sim.riverMap.length = riverLength;
        
        sim.initializeSystem();
        sim.runSimulation();
        sim.generateReport();
    end
    
    % Save scenario
    saveScenario = input('\nSave this scenario for future use? (y/N): ', 's');
    if strcmpi(saveScenario, 'y')
        scenario.name = scenarioName;
        scenario.numDrones = numDrones;
        scenario.numUFVs = numUFVs;
        scenario.numWaste = numWaste;
        scenario.riverLength = riverLength;
        scenario.simTime = simTime;
        
        filename = sprintf('Scenario_%s.mat', strrep(scenarioName, ' ', '_'));
        save(filename, 'scenario');
        fprintf('✓ Scenario saved to: %s\n', filename);
    end
end

function generatePerformanceCharts(sim)
    fprintf('\nGenerating performance visualization...\n');
    
    figure('Name', 'Performance Analysis', 'Position', [100 100 1200 600]);
    
    % Chart 1: Detection vs Collection
    subplot(2, 3, 1);
    categories = {'Detected', 'Collected', 'Remaining'};
    values = [sim.metrics.detections, sim.metrics.collections, ...
              sim.numWaste - sim.metrics.collections];
    bar(values);
    set(gca, 'XTickLabel', categories);
    title('Waste Management Status');
    ylabel('Count');
    grid on;
    
    % Chart 2: Efficiency
    subplot(2, 3, 2);
    if sim.metrics.detections > 0
        efficiency = (sim.metrics.collections / sim.metrics.detections) * 100;
    else
        efficiency = 0;
    end
    pie([efficiency, 100-efficiency], {'Collected', 'Not Collected'});
    title(sprintf('Collection Efficiency: %.1f%%', efficiency));
    
    % Chart 3: Fleet Utilization
    subplot(2, 3, 3);
    fleetData = [sim.numDrones, sim.numUFVs];
    bar(fleetData);
    set(gca, 'XTickLabel', {'UAVs', 'UFVs'});
    title('Fleet Deployment');
    ylabel('Number of Units');
    grid on;
    
    % Chart 4: Time Analysis
    subplot(2, 3, 4);
    if sim.metrics.collections > 0
        avgTime = sim.currentTime / sim.metrics.collections;
        bar([avgTime, sim.currentTime]);
        set(gca, 'XTickLabel', {'Avg per Waste', 'Total Time'});
        title('Time Metrics (seconds)');
        ylabel('Time (s)');
        grid on;
    end
    
    % Chart 5: System Alerts
    subplot(2, 3, 5);
    alertData = [sim.metrics.falseAlarms, sim.metrics.waterQualityAlerts];
    bar(alertData);
    set(gca, 'XTickLabel', {'False Alarms', 'Water Quality'});
    title('System Alerts');
    ylabel('Count');
    grid on;
    
    % Chart 6: Overall Performance Score
    subplot(2, 3, 6);
    detectionScore = (sim.metrics.detections / sim.numWaste) * 30;
    collectionScore = (sim.metrics.collections / sim.numWaste) * 40;
    timeScore = min(30, 30 * (sim.simulationTime / sim.currentTime));
    totalScore = detectionScore + collectionScore + timeScore;
    
    bar([detectionScore, collectionScore, timeScore]);
    hold on;
    plot([0 4], [totalScore totalScore], 'r--', 'LineWidth', 2);
    set(gca, 'XTickLabel', {'Detection', 'Collection', 'Time'});
    title(sprintf('Performance Score: %.1f/100', totalScore));
    ylabel('Score');
    legend('Components', 'Total', 'Location', 'best');
    grid on;
    
    % Add overall title
    sgtitle('JalRakshak System Performance Analysis', 'FontSize', 16, 'FontWeight', 'bold');
    
    fprintf('✓ Performance charts generated\n');
end
