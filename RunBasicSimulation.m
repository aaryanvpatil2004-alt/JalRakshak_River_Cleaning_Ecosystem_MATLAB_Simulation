%% ===================================================================
%  Quick Start Script - Basic JalRakshak Simulation
%  Run this script to start the basic river cleaning simulation
%% ===================================================================

clear all; close all; clc;

fprintf('╔════════════════════════════════════════════════════════╗\n');
fprintf('║     JalRakshak - River Cleaning System Simulation     ║\n');
fprintf('║              Basic Configuration Demo                  ║\n');
fprintf('╚════════════════════════════════════════════════════════╝\n\n');

%% User Configuration
fprintf('Please configure your simulation:\n\n');

% Ask user for configuration (or use defaults)
useDefaults = input('Use default settings? (Y/n): ', 's');

if isempty(useDefaults) || strcmpi(useDefaults, 'y')
    % Default configuration
    config.numDrones = 3;
    config.numUFVs = 2;
    config.numWaste = 15;
    config.simTime = 300;
    
    fprintf('\n✓ Using default configuration:\n');
    fprintf('  - UAVs: %d\n', config.numDrones);
    fprintf('  - UFVs: %d\n', config.numUFVs);
    fprintf('  - Waste Objects: %d\n', config.numWaste);
    fprintf('  - Simulation Time: %d seconds\n\n', config.simTime);
else
    % Custom configuration
    fprintf('\nEnter custom configuration:\n');
    config.numDrones = input('Number of UAVs (2-5): ');
    config.numUFVs = input('Number of UFVs (1-4): ');
    config.numWaste = input('Number of waste objects (10-30): ');
    config.simTime = input('Simulation time in seconds (100-500): ');
    fprintf('\n');
end

%% Run Simulation
fprintf('Starting simulation...\n\n');

try
    % Create simulation instance
    sim = RiverCleaningSimulation();
    
    % Apply configuration
    sim.numDrones = config.numDrones;
    sim.numUFVs = config.numUFVs;
    sim.numWaste = config.numWaste;
    sim.simulationTime = config.simTime;
    
    % Initialize system
    fprintf('Initializing system components...\n');
    sim.initializeSystem();
    
    fprintf('\n');
    fprintf('════════════════════════════════════════════════════════\n');
    fprintf('  Simulation Running - Close figure window to stop\n');
    fprintf('════════════════════════════════════════════════════════\n\n');
    
    % Run simulation
    sim.runSimulation();
    
    % Generate report
    fprintf('\nGenerating performance report...\n');
    sim.generateReport();
    
    % Save results
    saveResults = input('\nSave results to file? (Y/n): ', 's');
    if isempty(saveResults) || strcmpi(saveResults, 'y')
        timestamp = datestr(now, 'yyyy-mm-dd_HH-MM-SS');
        filename = sprintf('SimulationResults_%s.mat', timestamp);
        save(filename, 'sim', 'config');
        fprintf('✓ Results saved to: %s\n', filename);
    end
    
    fprintf('\n');
    fprintf('╔════════════════════════════════════════════════════════╗\n');
    fprintf('║          Simulation Completed Successfully!           ║\n');
    fprintf('╚════════════════════════════════════════════════════════╝\n');
    
catch ME
    fprintf('\n❌ Error occurred during simulation:\n');
    fprintf('   %s\n\n', ME.message);
    fprintf('   Stack trace:\n');
    for i = 1:length(ME.stack)
        fprintf('   - %s (line %d)\n', ME.stack(i).name, ME.stack(i).line);
    end
end

%% Post-Simulation Options
fprintf('\nPost-simulation options:\n');
fprintf('  1. Run again with different parameters\n');
fprintf('  2. View detailed analytics\n');
fprintf('  3. Exit\n\n');

choice = input('Select option (1-3): ', 's');

switch choice
    case '1'
        fprintf('\nRestarting simulation...\n\n');
        RunBasicSimulation;
    case '2'
        fprintf('\nAnalytics feature coming soon!\n');
    case '3'
        fprintf('\nThank you for using JalRakshak Simulation!\n');
    otherwise
        fprintf('\nInvalid choice. Exiting.\n');
end
