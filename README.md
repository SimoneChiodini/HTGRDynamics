# HTGRDynamics

**HTGRDynamics** is a Modelica library for steady-state and dynamic load-following simulations of a Pebble-Bed High-Temperature Gas-Cooled Reactor (PBHTGR), focusing on the Helical Coil Once-Through Steam Generator (**HCOTSG**) and the Balance of Plant (**BoP**).

* **Project & Documentation Portal:** [simonechiodini.github.io/HTGRDynamics](https://simonechiodini.github.io/HTGRDynamics/)

---

## Library Architecture

The library is organized into four main sub-packages inside `HTGRDynamics/`:

    HTGRDynamics/
    ├── package.mo                  # Top-level package entry point
    ├── SteamGenerator/             # Helical Coil Once-Through Steam Generator (HCOTSG) & standalone test
    ├── BalanceOfPlant/             # BoP configurations (with/without pumps), component tests & archive
    ├── Sim_SteadyState/            # Steady-state coupled full-plant simulation (Core + SG + BoP, no pump models)
    └── Sim_LoadFollowing/          # Load-following transient simulation of the secondary cycle (HCOTSG + BoP, no Core)

---

## Required Dependencies

Before loading `HTGRDynamics`, ensure the following external Modelica libraries are loaded in Dymola:

* **Modelica Standard Library** (MSL)
* **ThermoPower** — open-source library for thermal-hydraulic power plant modeling (publicly available on GitHub).
* **TANDEM** — library for energy system and Balance of Plant components developed at **Politecnico di Milano** *(not publicly distributed; must be requested directly from the Politecnico di Milano research group)*.
* **NRGcollection** — nuclear reactor core modeling library developed by the Nuclear Engineering group at **Politecnico di Milano** *(internal library required for full-plant coupled simulations; must be requested directly from Politecnico di Milano / thesis supervisors)*.

---

## Getting Started

1. **Download the repository:** Click **Code → Download ZIP** (or clone the repository locally).
2. **Load dependencies first:** Open **Dymola** and load `ThermoPower`, `TANDEM`, and `NRGcollection`.
3. **Open the top-level package:** Load **`HTGRDynamics/package.mo`** (*File → Open*).
   > **Note:** Always open the root `HTGRDynamics/package.mo` file. Do not open `package.mo` files inside individual sub-folders directly, as they rely on the parent namespace (`within HTGRDynamics;`) and cross-package references.

### Environment & Core Notes

* **Simulation Environment (Dymola):** The entire `HTGRDynamics` library was developed and verified in **Dymola**. Using **Dymola** is required to run the models reliably, as OpenModelica exhibits compiler and solver compatibility issues with several components and dependent libraries.
* **Reactor Core Reference:** In `Sim_SteadyState.FullPlant_NoPumps`, the reactor core block points to the legacy `Thesis_work` path and must be linked locally to the official `NRGcollection` core package provided by Politecnico di Milano.

---

## Documentation

* **Web Guide:** [https://simonechiodini.github.io/HTGRDynamics/](https://simonechiodini.github.io/HTGRDynamics/)
* **Technical Manual (LaTeX / PDF):** Available in the `docs/` folder *(work in progress)*.
