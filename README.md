<div align="center">

<img src="docs/hero.jpg" alt="Smart Crop Disease Detector: upload a leaf photo, get a diagnosis and treatment plan" width="760">

# Smart Crop Disease Detector

### Snap a leaf. Get a diagnosis and a treatment plan.

![Python](https://img.shields.io/badge/Python-3.8+-3776AB?style=flat-square&logo=python&logoColor=white)
![TensorFlow](https://img.shields.io/badge/TensorFlow-CNN-FF6F00?style=flat-square&logo=tensorflow&logoColor=white)
![Prolog](https://img.shields.io/badge/SWI--Prolog-Expert%20System-E3342F?style=flat-square)
![Gradio](https://img.shields.io/badge/Gradio-UI-F97316?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)

</div>

---

## ⚡ What it does

A hybrid AI that **sees** the disease with deep learning and **reasons** about the cure with an expert system.

1. 🤖 **CNN classifies** the leaf image into one of 10 classes (MobileNet transfer learning)
2. 🧠 **Prolog reasons** about treatments, filtered by growth stage and recent weather
3. 📋 **You get** treatments, prevention steps, and an urgency level, plus a confidence score and alternative predictions when the model isn't sure

## 📊 By the numbers

| | |
|---|---|
| **94.4%** | classification accuracy |
| **10** | classes across 4 crops (including healthy) |
| **374** | facts and rules in the Prolog knowledge base |
| **65%** | confidence threshold; below it, the UI shows the top alternatives |

## 🌱 What it covers

| Crop | Diseases |
|---|---|
| 🍅 **Tomato** | Early Blight · Late Blight · Leaf Mold |
| 🥔 **Potato** | Early Blight · Late Blight |
| 🌽 **Corn** | Common Rust · Northern Leaf Blight |
| 🌾 **Wheat** | Leaf Rust · Septoria |

Recommendations adapt to **growth stage** (seedling · vegetative · flowering · harvest) and **weather** (dry · normal · wet).

## 🚀 Run it in 60 seconds

The trained model is already in `models/`. You only need SWI-Prolog installed on your system:

- Ubuntu/Debian: `sudo apt-get install swi-prolog`
- macOS: `brew install swi-prolog`
- Windows: [download SWI-Prolog](https://www.swi-prolog.org/download/stable)

```bash
git clone https://github.com/Muhammad-Faizan-DS/crop-disease-detector.git
cd crop-disease-detector
pip install -r requirements.txt
python app.py
```

Open **http://localhost:7860**, upload a leaf photo, pick the crop, growth stage and weather, and hit **Diagnose**.

Use it from Python:

```python
from cnn_classifier import CropDiseaseClassifier
from prolog_engine import CropDiseaseExpert

result = CropDiseaseClassifier().predict("leaf_image.jpg")
diagnosis = CropDiseaseExpert().get_diagnosis(
    disease_label=result["disease"], growth_stage="vegetative", weather="wet"
)
print(diagnosis["disease"], diagnosis["urgency_label"])
print(diagnosis["treatments"])
```

## 🧠 How it works

```
 leaf photo ──► CNN (MobileNet, 128×128) ──► disease + confidence
                                                   │
 growth stage + weather ─────────────────────────► Prolog knowledge base
                                                   │
                                      treatments · prevention · urgency
```

The Prolog side encodes rules such as *"recommend a treatment only if it is safe at the current growth stage"*:

```prolog
recommend_treatment(Disease, GrowthStage, TreatmentName, Method, Frequency) :-
    treatment(Disease, TreatmentName, Method, Frequency),
    stage_safe(TreatmentName, GrowthStage).
```

## 📁 Project map

```
crop-disease-detector/
├── app.py               # Gradio web interface (CNN → Prolog → formatted result)
├── cnn_classifier.py    # model loading + prediction
├── prolog_engine.py     # Python ↔ SWI-Prolog bridge (pyswip)
├── prolog/knowledge_base.pl
├── models/crop_disease_model.h5
└── packages.txt         # system packages (swi-prolog) for hosted deployments
```

## 🔧 Troubleshooting

- **"SWI-Prolog is missing"**: install it (see above) and check that `which swipl` finds it.
- **Low-confidence result**: use a well-lit photo with the leaf filling most of the frame.

## 🗺️ Ideas for next

- More crops and diseases
- Regional treatment variations in the knowledge base
- A training pipeline in the repo (the model was trained in Colab)
- A mobile wrapper for use in the field

---

<div align="center">

Built by [**Muhammad Faizan**](https://github.com/Muhammad-Faizan-DS) for *AI2704 Programming for AI* (Spring 2026) · MIT licensed

</div>
