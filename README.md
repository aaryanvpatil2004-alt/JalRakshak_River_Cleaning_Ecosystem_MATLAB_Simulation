# 🌊 JalRakshak: AI-Based River Monitoring \& Cleaning System

A MATLAB simulation of a coordinated, multi-agent cyber-physical system for autonomous river cleaning. **JalRakshak** ("Water Protector") models the real-world deployment of **Unmanned Aerial Vehicles (UAVs)** for waste detection and **Unmanned Floating Vehicles (UFVs)** for automated collection, orchestrated by a **Central Control Station (CCS)**.

\---

## 🎯 The Problem

Urban and semi-urban river networks suffer from persistent solid-waste pollution — plastics, metal debris, organic matter — that manual cleanup crews struggle to track and remove efficiently, safely, or at scale.

Automating this process reduces to a **dynamic resource allocation and routing problem**:

> Given a limited fleet of collection vessels (UFVs), how do we optimally assign and route them to intercept continuously drifting waste targets — identified in real time by aerial scouts (UAVs) — across a dynamic river environment, while respecting battery, payload, and travel-time constraints?

This is a variant of the classical **multi-vehicle dynamic pickup problem**, combining:

* **Sensor coverage** — ensuring the river surface is adequately patrolled and waste is detected before it drifts out of range.
* **Combinatorial task assignment** — matching detected waste items to the "best" available vehicle under a cost function.
* **Constrained path planning** — routing each vehicle around river boundaries and other obstacles via the shortest feasible path.
* **Resource-constrained scheduling** — tracking battery drain, cargo load, and docking cycles so the fleet remains operational over the full mission duration.

The simulation provides a testbed to evaluate fleet coordination, routing algorithms, and environmental-impact prioritization *before* committing to physical hardware deployment.

\---

## 🧠 The Approach

The system is decomposed into three cooperating subsystems, each governed by specific logic and equations.

### 1\. Detection \& State Estimation (UAVs)

* Drones execute predefined **lawnmower sweep patterns** to maximize river-surface coverage per unit time.
* A waste object is considered "detected" once it falls within the UAV's detection radius (\~80–100 m), determined by the Euclidean distance check:

$$d(\\text{UAV}, \\text{waste}) = \\sqrt{(x\_u - x\_w)^2 + (y\_u - y\_w)^2} \\leq R\_{\\text{detect}}$$

* A simulated **Convolutional Neural Network (CNN)** classifier then assigns each detection:

  * A **waste category** (Plastic, Metal, Organic, Paper, Glass, Styrofoam)
  * A **confidence score**, filtered against a detection threshold (≥75%) to suppress false alarms

### 2\. Task Assignment (Central Control Station)

The CCS acts as the coordination hub and IoT aggregator. Each confirmed detection is inserted into a **priority queue**, ordered by a custom cost function that balances environmental urgency against operational cost:

$$\\text{Priority}(w) = \\alpha \\cdot \\text{ImpactScore}(w) - \\beta \\cdot \\min\_{i \\in \\text{UFVs}} d(\\text{UFV}\_i, w)$$

where `ImpactScore(w)` reflects the waste type's environmental severity (e.g., plastics and metals weighted higher than organics), and the distance term favors assigning waste to the nearest *available* (non-full, sufficiently charged) UFV. Weights `α` and `β` are tunable to shift priority between environmental urgency and travel efficiency.

### 3\. Path Planning \& Kinematics (UFVs)

* Each assigned UFV computes a route to its target using the **A\* (A-Star) search algorithm**, which finds the shortest path while avoiding river boundaries and static obstacles. A\* evaluates each node via:

$$f(n) = g(n) + h(n)$$

where `g(n)` is the accumulated travel cost from the start node and `h(n)` is a heuristic (straight-line distance) estimating the remaining cost to the goal.

* All vehicle kinematics update on a discrete **1 Hz time step** (`dt = 1s`):

$$\\vec{p}(t + dt) = \\vec{p}(t) + \\vec{v} \\cdot dt$$

alongside per-step updates to **battery level**, **cargo load**, and **water-quality sensor readings** (pH, turbidity, temperature, dissolved oxygen) collected en route.

### System Workflow

```
1. DETECTION            2. COORDINATION            3. COLLECTION            4. RETURN
   UAV patrol      →        CCS receives      →       UFV routes to    →      UFV docks,
   \& CNN scan               detection,                target via A\*,          offloads waste,
                            queues by priority,        collects waste,         metrics logged
                            selects best UFV           updates load
```

\---

## ⚙️ System Components

### 1\. UAV Fleet (Aerial Scouts)

|Spec|Value|
|-|-|
|Flight speed|15–18 m/s|
|Detection range|80–100 m|
|Detection method|Simulated CNN classifier|
|Confidence threshold|75%|

**Capabilities:** GPS tracking, autonomous patrol patterns, battery drain modeling, waste classification (Plastic, Metal, Organic, Paper, Glass, Styrofoam).

### 2\. Central Control Station (CCS)

**Capabilities:** Receives and validates UAV detections, maintains the priority queue, performs optimal UFV assignment (impact score + distance), triggers A\* path computation, generates system alerts (low battery, poor water quality).

### 3\. UFV Fleet (Collection Vessels)

|Spec|Value|
|-|-|
|Navigation speed|3.0 m/s|
|Load capacity|50–60 kg|
|Power|Solar-powered|
|Sensors|pH, turbidity, temperature, dissolved oxygen|

**Capabilities:** A\*-based autonomous navigation, conveyor-based collection, autonomous docking, continuous water-quality monitoring.

\---

## 🚀 Getting Started

### Prerequisites

* **MATLAB Version:** R2019b or later (**R2021a+ recommended** for optimal UI rendering)
* **Required Toolboxes:**

  * MATLAB Base *(required)*
  * Optimization Toolbox *(optional — enables advanced A\* path-planning features)*
  * Statistics and Machine Learning Toolbox *(optional — used for detection/classification analytics)*
* **Hardware Recommendations:** 8 GB RAM, multi-core CPU, 1920×1080 display for optimal visualization

### Installation

```bash
git clone https://github.com/yourusername/JalRakshak\_Simulation.git
cd JalRakshak\_Simulation
```

### File Structure

```
JalRakshak\_Simulation/
│
├── RiverCleaningSimulation\_Main.m   # Main simulation class (basic version)
├── EnhancedRiverSystem.m            # Advanced simulation with AI \& sensors
├── RunBasicSimulation.m             # Quick-start script (basic)
├── RunEnhancedSimulation.m          # Quick-start script (enhanced)
└── README.md                        # This file
```

### How to Run It

**Option 1 — Basic Simulation** *(core navigation and collection logic)*

```matlab
% Quick start:
RunBasicSimulation

% Or step-by-step:
clear all; close all; clc;
sim = RiverCleaningSimulation();
sim.initializeSystem();
sim.runSimulation();
sim.generateReport();
```

**Option 2 — Enhanced Simulation** *(adds AI classification, water-quality sensors, and live dashboard)*

```matlab
% Quick start:
RunEnhancedSimulation

% Or step-by-step:
clear all; close all; clc;
enhancedSim = EnhancedRiverSystem();
enhancedSim.runFullSimulation();
```

\---

## 📊 Live Dashboard \& Visualization

During execution, the simulation renders a real-time visualization:

**Main River View**

* River boundaries and flow direction
* UAV positions (blue triangles)
* UFV positions and paths (green squares / dashed lines)
* Uncollected waste (red/orange circles)
* Central Control Station (yellow pentagon)

**Status Panel**

* Current simulation time
* Waste statistics (detected vs. collected)
* UAV status and battery levels
* UFV status, current task, and distance traveled

**Enhanced Dashboard** *(EnhancedRiverSystem only)*

* Real-time system metrics and performance graphs
* Live water-quality readings (pH, turbidity, temperature, DO)
* Alert notifications (battery, water quality)

\---

## 📈 Performance Metrics

|Category|Metrics Tracked|
|-|-|
|**Detection**|Total detections, detection rate (objects/min), avg. detection time, false-alarm count|
|**Collection**|Total collections, collection rate (objects/min), avg. collection time, total waste weight (kg)|
|**Efficiency**|Collection efficiency (%), UAV/UFV distance traveled, battery consumption|
|**Water Quality**|pH, turbidity (NTU), temperature (°C), dissolved oxygen (mg/L), alert count|

\---

## ⚙️ Configuration Parameters

```matlab
% Fleet size
numDrones = 3;            % Number of UAVs
numUFVs = 2;               % Number of UFVs
numWaste = 15;              % Number of waste objects

% Timing
simulationTime = 300;      % Simulation duration (s)
timeStep = 1;               % Update interval (s)

% River dimensions
riverLength = 1000;         % meters
riverWidth = 200;           % meters
```

```matlab
% UAV parameters
speed = 15.0;                % Flight speed (m/s)
detectionRange = 80;         % Detection radius (m)
battery = 100;                % Initial battery (%)
```

```matlab
% UFV parameters
speed = 3.0;                  % Navigation speed (m/s)
capacity = 50;                 % Load capacity (kg)
collectionTime = 10;           % Time to collect waste (s)
```

\---

## 🧪 Example Use Cases

**1. Scalability \& Fleet Optimization**

```matlab
sim = RiverCleaningSimulation();
sim.numDrones = 5;      % Scale up aerial detection
sim.numUFVs = 3;         % Increase collection bandwidth
sim.numWaste = 50;        % Simulate a heavy pollution event
sim.runSimulation();
```

**2. Environmental Focus (Water Quality)**

```matlab
enhancedSim = EnhancedRiverSystem();
enhancedSim.waterQualitySensors.enableContinuousMonitoring();
enhancedSim.runFullSimulation();
```

**3. Fleet-Size Sweep (Performance Testing)**

```matlab
for numDrones = \[2, 3, 5, 7]
    for numUFVs = \[1, 2, 3, 4]
        sim = RiverCleaningSimulation();
        sim.numDrones = numDrones;
        sim.numUFVs = numUFVs;
        sim.initializeSystem();
        sim.runSimulation();
        % Log metrics for analysis
    end
end
```

**4. Waste-Load Scalability Analysis**

```matlab
wasteAmounts = \[10, 20, 50, 100];
for amount = wasteAmounts
    sim = RiverCleaningSimulation();
    sim.numWaste = amount;
    sim.runSimulation();
end
```

\---

## 🔧 Customization

**Add more drones**

```matlab
obj.numDrones = 5;   % Increase from default
```

**Change river dimensions**

```matlab
obj.riverMap.length = 2000;   % 2 km river
obj.riverMap.width = 300;     % 300 m wide
```

**Adjust detection range**

```matlab
obj.drones(i).detectionRange = 120;   % 120 m range
```

**Define custom waste types**

```matlab
wasteTypes = {'Plastic\_Bottle', 'Fishing\_Net', 'Tire', 'Custom\_Type'};
```

**Custom path planning:** replace `calculateShortestPath()` with your own A\* / RRT implementation in the UFV class.

\---

## 🐛 Troubleshooting

|Issue|Fix|
|-|-|
|Visualization not updating|Add `drawnow; pause(0.01);` after `updateVisualization()`|
|Simulation running too fast|Increase pause duration in the main loop, e.g. `pause(0.05)`|
|Out of memory on large runs|Reduce logging frequency, e.g. only call `updateVisualization()` every 10 steps: `if mod(t, 10) == 0 ... end`|

\---

## 📝 Output

The simulation produces:

* Real-time console logs
* Text-format performance reports (via `generateReport()`)
* Optional CSV export of metrics
* Optional MATLAB `.fig` files of visualizations

\---

## 🤝 Contributing \& Future Enhancements

This project is under active development. Planned enhancements include:

* \[ ] Integration of real pre-trained ML models for hardware-in-the-loop testing
* \[ ] Multi-river coordination and cloud connectivity simulation
* \[ ] Real GPS coordinate conversion (Lat/Long instead of Cartesian)
* \[ ] Citizen reporting interface
* \[ ] Biodiversity monitoring
* \[ ] Emergency alert response
* \[ ] Historical data analytics

To contribute: fork the repository, make your changes, and submit a pull request. If you're adding new path-planning logic, please modify the `calculateShortestPath()` method in the UFV class. New sensors should extend `AdvancedUFV.configureSensors()`, and new UAV behaviors should modify `UAV.updatePosition()`.

\---

## 📄 License

This simulation is provided for educational, research, and portfolio demonstration purposes.

\---

**Version:** 2.0
**Status:** Production Ready ✅

