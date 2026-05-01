# 🌿 Smart Crop Disease Detector

[![MIT License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Python 3.8+](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/)

A hybrid AI system that diagnoses crop diseases from leaf images using **deep learning (CNN)** and **expert reasoning (PROLOG)**, providing targeted treatment and prevention advice tailored to farm conditions.

## What It Does

Upload a photo of a diseased leaf, and the system will:

1. **🤖 Classify the Disease** — CNN model analyzes the image and identifies the disease
2. **🧠 Expert Reasoning** — PROLOG knowledge base queries context-specific treatments
3. **📋 Actionable Recommendations** — Returns treatments, preventions, and urgency levels based on:
   - Current growth stage (seedling, vegetative, flowering, harvest)
   - Weather conditions (dry, normal, wet)
   - Crop type (tomato, potato, corn, wheat)

## Key Features

- **Multi-Crop Support** — Detects diseases across tomato, potato, corn, and wheat
- **10 Disease Classes** — Including early/late blight, rust, leaf mold, and septoria
- **Context-Aware Recommendations** — Treatments filtered by growth stage and weather
- **Urgency Classification** — Immediate action vs. monitoring priorities
- **Hybrid AI Architecture** — CNN for image analysis + PROLOG for expert knowledge
- **Web Interface** — Gradio-powered UI for easy accessibility
- **Confidence Scoring** — Displays model confidence with alternative predictions

## Supported Diseases

| Crop | Diseases |
|------|----------|
| **Tomato** | Early Blight, Late Blight, Leaf Mold |
| **Potato** | Early Bllight, Late Blight |
| **Corn** | Common Rust, Northern Leaf Blight |
| **Wheat** | Leaf Rust, Septoria |

## Getting Started

### Prerequisites

- **Python 3.8+**
- **SWI-Prolog** installed on your system
  - Ubuntu/Debian: `sudo apt-get install swi-prolog`
  - macOS: `brew install swi-prolog`
  - Windows: Download from [swi-prolog.org](https://www.swi-prolog.org/download/stable)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Jo-hn-bit/crop-disease-detector.git
   cd crop-disease-detector
   ```

2. **Install Python dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Add the trained model:**
   - Place your trained CNN model (`crop_disease_model.h5`) in the `models/` directory
   - The model should output 10 classes in alphabetical order (see `cnn_classifier.py`)

### Running the Application

Start the web interface:

```bash
python app.py
```

The interface will launch at `http://localhost:7860`

### Testing Components

**Test the CNN classifier:**
```bash
python cnn_classifier.py
```

**Test the PROLOG engine:**
```bash
python prolog_engine.py
```

## Usage Example

```python
from cnn_classifier import CropDiseaseClassifier
from prolog_engine import CropDiseaseExpert

# Initialize components
classifier = CropDiseaseClassifier()
expert = CropDiseaseExpert()

# Predict disease from image
result = classifier.predict("leaf_image.jpg")
disease = result["disease"]  # e.g., "tomato_early_blight"
confidence = result["confidence"]

# Get expert recommendations
diagnosis = expert.get_diagnosis(
    disease_label=disease,
    growth_stage="vegetative",
    weather="wet"
)

print(f"Disease: {diagnosis['disease']}")
print(f"Urgency: {diagnosis['urgency_label']}")
print(f"Treatments: {diagnosis['treatments']}")
print(f"Prevention: {diagnosis['preventions']}")
```

## Project Structure

```
crop-disease-detector/
├── app.py                    # Gradio web interface
├── cnn_classifier.py         # CNN disease classification
├── prolog_engine.py          # PROLOG expert system bridge
├── models/                   # Pre-trained models
│   └── crop_disease_model.h5 (download/train separately)
├── prolog/                   # PROLOG knowledge base
│   └── knowledge_base.pl     # Disease info, treatments, rules
├── requirements.txt          # Python dependencies
├── packages.txt              # System packages (swi-prolog)
├── LICENSE                   # MIT License
└── README.md                 # This file
```

## Architecture

### CNN Classifier (`cnn_classifier.py`)
- **Model:** MobileNet transfer learning
- **Input:** 128×128 RGB leaf image
- **Output:** 10-class disease prediction with confidence scores
- **Confidence Threshold:** 65% (flags low-confidence predictions)

### PROLOG Engine (`prolog_engine.py`)
- **Knowledge Base:** 374 facts + rules covering:
  - Disease descriptions and spread rates
  - Treatment methods and application frequencies
  - Growth stage safety constraints
  - Weather-based prevention strategies
  - Urgency classification logic

### Integration (`app.py`)
- Orchestrates CNN → PROLOG → formatted output pipeline
- Handles errors gracefully (missing models, Prolog unavailable)
- Formats results as markdown for readability

## Configuration

### Model Classes
Defined in `cnn_classifier.py`, must match training data:
```python
CLASS_NAMES = [
    "corn_common_rust",
    "corn_northern_leaf_blight",
    "healthy",
    "potato_early_blight",
    "potato_late_blight",
    "tomato_early_blight",
    "tomato_late_blight",
    "tomato_leaf_mold",
    "wheat_leaf_rust",
    "wheat_septoria",
]
```

### Growth Stages & Weather
Available inputs in the UI:
- **Growth Stages:** seedling, vegetative, flowering, harvest
- **Weather Conditions:** dry, normal, wet

## Knowledge Base

The PROLOG knowledge base (`prolog/knowledge_base.pl`) contains:

- **150+ treatment definitions** — specific methods and frequencies
- **Disease urgency rules** — based on spread rate (slow/moderate/fast)
- **Stage-safety constraints** — which treatments are safe at each growth stage
- **Prevention strategies** — weather-dependent actions

Example rule from the knowledge base:
```prolog
% Recommend treatment if it's safe at the current growth stage
recommend_treatment(Disease, GrowthStage, TreatmentName, Method, Frequency) :-
    treatment(Disease, TreatmentName, Method, Frequency),
    stage_safe(TreatmentName, GrowthStage).
```

## Dependencies

### Python Packages
- **gradio** — Web interface
- **tensorflow-cpu** — CNN inference
- **pyswip** — Python-PROLOG bridge
- **pillow** — Image processing
- **numpy** — Numerical operations

### System Packages
- **swi-prolog** — Logic programming engine

## Troubleshooting

### Error: "Model file not found"
- Ensure `crop_disease_model.h5` exists in `models/` directory
- The app will auto-search subdirectories for `.h5` files

### Error: "SWI-Prolog is missing"
- Install SWI-Prolog (see Prerequisites)
- Verify `which swipl` returns the path
- Check that `knowledge_base.pl` is in `prolog/` directory

### Low confidence predictions
- The UI displays top 3 alternatives when confidence < 65%
- High-quality, well-lit leaf images improve accuracy
- Ensure leaf fills most of the frame

## Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/your-feature`)
3. Commit changes (`git commit -am 'Add your feature'`)
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a Pull Request

### Development Areas
- Expand disease coverage (more crops and diseases)
- Improve PROLOG knowledge base with regional treatment variations
- Implement model training pipeline
- Add mobile app wrapper for field use

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Support & Documentation

- **Issues:** [GitHub Issues](https://github.com/Jo-hn-bit/crop-disease-detector/issues)
- **Pull Requests:** [GitHub PRs](https://github.com/Jo-hn-bit/crop-disease-detector/pulls)
- **Knowledge Base:** See `prolog/knowledge_base.pl` for treatment and disease definitions

## Citation

If you use this project in your research or application, please cite:

```
Crop Disease Detector (2026). GitHub. Retrieved from https://github.com/Jo-hn-bit/crop-disease-detector
```

---

**Built with ❤️ for sustainable agriculture** — AI2704 Programming for AI, Spring 2026