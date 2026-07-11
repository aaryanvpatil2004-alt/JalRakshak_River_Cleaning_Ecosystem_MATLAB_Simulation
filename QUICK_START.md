# JalRakshak MATLAB Simulation - Quick Reference Guide

## 🚀 Getting Started (3 Simple Steps)

### Step 1: Choose Your Simulation Type

```matlab
% Option A: Basic Simulation (Simple \& Fast)
RunBasicSimulation

% Option B: Enhanced Simulation (Full Features)
RunEnhancedSimulation

% Option C: Interactive Demo
DemoScript
```

### Step 2: Follow On-Screen Prompts

* Select number of drones and UFVs
* Set simulation duration
* Enable desired features

### Step 3: View Results

* Watch real-time visualization
* Read performance report
* Save results for later analysis

\---

## 📝 File Descriptions

|File|Purpose|When to Use|
|-|-|-|
|`RiverCleaningSimulation\_Main.m`|Core basic simulation|Learning the system|
|`EnhancedRiverSystem.m`|Advanced features|Production scenarios|
|`RunBasicSimulation.m`|Quick start for basic|First time users|
|`RunEnhancedSimulation.m`|Quick start for enhanced|Advanced users|
|`DemoScript.m`|Interactive demonstrations|Presentations|
|`README.md`|Full documentation|Reference guide|

\---

## ⚡ Quick Commands

### Run Default Basic Simulation

```matlab
clear all; close all; clc;
sim = RiverCleaningSimulation();
sim.initializeSystem();
sim.runSimulation();
```

### Run Default Enhanced Simulation

```matlab
clear all; close all; clc;
enhanced = EnhancedRiverSystem();
enhanced.runFullSimulation();
```

### Custom Configuration

```matlab
sim = RiverCleaningSimulation();
sim.numDrones = 5;        % 5 UAVs
sim.numUFVs = 3;          % 3 UFVs
sim.numWaste = 25;        % 25 waste objects
sim.simulationTime = 400; % 400 seconds
sim.initializeSystem();
sim.runSimulation();
```

\---

## 🎯 Common Use Cases

### Use Case 1: Test Fleet Size Impact

```matlab
for drones = \[2, 3, 5]
    sim = RiverCleaningSimulation();
    sim.numDrones = drones;
    sim.runSimulation();
    % Compare results
end
```

### Use Case 2: Evaluate Different River Sizes

```matlab
sim = RiverCleaningSimulation();
sim.riverMap.length = 2000;  % 2km river
sim.riverMap.width = 300;    % 300m wide
sim.runSimulation();
```

### Use Case 3: Stress Testing

```matlab
enhanced = EnhancedRiverSystem();
enhanced.numWaste = 50;      % High pollution
enhanced.numDrones = 7;      % Maximum fleet
enhanced.runFullSimulation();
```

\---

## 📊 Understanding Output

### Console Output

```
\[T=45s] 📷 UAV-1 detected Plastic\_Bottle (92% conf) at GPS \[18.52045, 73.85678]
\[T=47s] 🎯 CCS assigned UFV-1 to collect waste #3
\[T=89s] 🚢 UFV-1 arrived at collection point
\[T=99s] ♻️  UFV-1 collected Plastic\_Bottle (0.35 kg)
\[T=156s] 🏠 UFV-1 returned to dock
```

### Performance Metrics

* **Detection Rate**: Objects detected per minute
* **Collection Efficiency**: % of detected waste collected
* **System Efficiency**: % of total waste cleaned
* **Response Time**: Average time from detection to collection

\---

## 🎨 Visualization Guide

### Main View Elements

* **Blue Triangles (^)**: UAVs/Drones
* **Green Squares (■)**: UFVs
* **Red Circles (●)**: Undetected waste
* **Orange Circles (●)**: Detected waste
* **Yellow Pentagon (⬟)**: Central Control Station
* **Dashed Lines (---)**: UFV navigation paths

### Status Panel Shows

* Current simulation time
* Waste detection/collection counts
* UAV battery levels
* UFV operational status
* Distance traveled

\---

## 🔧 Troubleshooting

### Problem: Simulation runs too fast

**Solution:**

```matlab
% In the main loop, increase pause time
pause(0.1);  % Slow down to 0.1 seconds per frame
```

### Problem: Out of memory

**Solution:**

```matlab
% Reduce simulation scale
sim.numWaste = 10;        % Fewer objects
sim.simulationTime = 200; % Shorter duration
```

### Problem: Visualization not updating

**Solution:**

```matlab
% Add after visualization update
drawnow;
pause(0.01);
```

### Problem: Cannot see small waste objects

**Solution:**

```matlab
% In visualization code, increase marker size
'MarkerSize', 12  % Make markers bigger
```

\---

## 📈 Performance Tips

### Faster Simulation

* Reduce `numWaste` to 10-15
* Set `simulationTime` to 200
* Update visualization every 5 seconds instead of 1

### More Realistic Simulation

* Use EnhancedRiverSystem
* Enable all features (GPS, AI, Water Quality)
* Increase river dimensions
* Add more waste variety

### Better Visualization

* Run on larger screen (1920x1080+)
* Use `figure('Position', \[x y width height])` to resize
* Save figure: `saveas(gcf, 'simulation.png')`

\---

## 💾 Saving \& Loading Results

### Save Simulation Results

```matlab
% After simulation completes
save('my\_simulation.mat', 'sim');

% Save specific metrics
results.detected = sim.detectedWasteCount;
results.collected = sim.collectedWasteCount;
save('results.mat', 'results');
```

### Load Previous Results

```matlab
load('my\_simulation.mat');
% Analyze saved simulation
sim.generateReport();
```

\---

## 📞 Need Help?

1. **Read the full README.md** for detailed documentation
2. **Check code comments** - every function is documented
3. **Run DemoScript.m** - see all features in action
4. **Test with small parameters** first (2 drones, 1 UFV, 5 waste)

\---

## 🎓 Learning Path

### Beginner

1. Run `RunBasicSimulation.m`
2. Try different drone/UFV counts
3. Watch the visualization

### Intermediate

1. Run `DemoScript.m` - try different scenarios
2. Modify simulation parameters
3. Understand the workflow

### Advanced

1. Run `EnhancedRiverSystem.m`
2. Customize AI detection thresholds
3. Implement custom path planning
4. Add new sensor types

\---

## 📋 Checklist for First Run

* \[ ] MATLAB R2019b or later installed
* \[ ] All .m files in same directory or MATLAB path
* \[ ] Enough RAM (4GB minimum)
* \[ ] Display resolution 1920x1080+ (recommended)
* \[ ] Close other heavy applications
* \[ ] Start with `RunBasicSimulation.m`

\---

## ⚙️ Default Configuration

```matlab
Basic Simulation Defaults:
- UAVs: 3
- UFVs: 2
- Waste Objects: 15
- Simulation Time: 300 seconds
- River: 1000m x 200m

Enhanced Simulation Defaults:
- UAVs: 3 (with AI cameras)
- UFVs: 2 (with sensors)
- Waste Objects: 20
- Simulation Time: 400 seconds
- River: 1500m x 250m
- GPS: Enabled
- AI Detection: Enabled (92% accuracy)
- Water Quality: Enabled
```

\---

## 🌟 Success Indicators

A successful simulation should show:

* ✅ All drones patrolling continuously
* ✅ Waste objects turning orange when detected
* ✅ UFVs navigating to detected waste
* ✅ Waste disappearing when collected
* ✅ UFVs returning to dock
* ✅ Increasing collection count
* ✅ Final report with >70% collection efficiency

\---

**Version**: 2.0  
**Last Updated**: February 2026  
**Status**: Production Ready ✅

For detailed documentation, see README.md

