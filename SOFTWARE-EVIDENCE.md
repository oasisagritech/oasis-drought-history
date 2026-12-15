# Drought History · software checks

15 December 2026 · Stage: Concept (TRL 2). These are software checks on synthetic data, not a hardware or field result.

**Tested function** — Blocked treatment analysis. All inputs are synthetic.

## Result

9 automated tests passed. The synthetic example produced a 3 g interaction, −1 g early cost and 2 g late effect. The browser calculation and Python agreed on 300 generated inputs. Allocation and the separate blocked trial summary ran from the command line.

## Repeat the run

Run from this project directory using Python 3.13 and pytest. Use NumPy for sensor models and signal simulations, Pillow for AquaGreen, Node.js for browser parity and Drumline, and a C++17 compiler for firmware replay. The combined package includes the tested versions.

```
python -m pytest -q
python analyze.py example.csv
python trial.py allocate --seed 2026
python trial.py summarize synthetic-trial.csv
```

## Evidence still needed

Check weighing and run the four treatment histories on independently assigned pots.

Base revision before this release: [590bc08830](https://github.com/oasisagritech/oasis-drought-history/commit/590bc08830d5d75c6ac5488b75a1bbb3a1511d7d). See [test log](software-evidence/run.txt).
