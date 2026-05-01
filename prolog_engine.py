"""
prolog_engine.py — Python-PROLOG bridge using pyswip
Loads the knowledge base and provides query methods for the main app.
"""

import os
import sys
from pyswip import Prolog


class CropDiseaseExpert:
    """
    Wraps SWI-PROLOG knowledge base for crop disease treatment reasoning.
    Uses pyswip to assert CNN results and query treatment recommendations.
    """

    def __init__(self):
        self.prolog = Prolog()
        self._load_knowledge_base()

    def _load_knowledge_base(self):
        """Load the PROLOG knowledge base file."""
        # Find the .pl file relative to this script
        script_dir = os.path.dirname(os.path.abspath(__file__))
        kb_path = os.path.join(script_dir, "prolog", "knowledge_base.pl")

        # pyswip needs forward slashes even on Windows
        kb_path = kb_path.replace("\\", "/")

        if not os.path.exists(kb_path):
            raise FileNotFoundError(
                f"Knowledge base not found at: {kb_path}\n"
                f"Make sure knowledge_base.pl is in the prolog/ folder."
            )

        self.prolog.consult(kb_path)
        print(f"[PROLOG] Knowledge base loaded from: {kb_path}")

    def get_diagnosis(self, disease_label, growth_stage, weather):
        """
        Main method — takes CNN output + context and returns full diagnosis.

        Args:
            disease_label: str — disease name from CNN (e.g. 'tomato_early_blight')
            growth_stage: str — one of: seedling, vegetative, flowering, harvest
            weather: str — one of: dry, normal, wet

        Returns:
            dict with keys: disease, description, urgency_level, urgency_label,
                            treatments, preventions
        """
        if disease_label == "healthy":
            return {
                "disease": "healthy",
                "description": "No disease detected — your crop looks healthy!",
                "urgency_level": 0,
                "urgency_label": "NO ACTION NEEDED",
                "treatments": [],
                "preventions": [
                    {
                        "action": "Continue regular monitoring and good agricultural practices",
                        "reason": "Prevention is always better than cure"
                    }
                ],
            }

        result = {
            "disease": disease_label,
            "description": "",
            "urgency_level": 0,
            "urgency_label": "UNKNOWN",
            "treatments": [],
            "preventions": [],
        }

        # Get disease description
        try:
            info_query = list(self.prolog.query(
                f"get_disease_info({disease_label}, CropType, Description)"
            ))
            if info_query:
                result["description"] = str(info_query[0]["Description"])
        except Exception as e:
            print(f"[PROLOG] Warning — disease info query failed: {e}")

        # Get urgency
        try:
            urgency_query = list(self.prolog.query(
                f"get_urgency({disease_label}, UrgencyLevel, UrgencyLabel)"
            ))
            if urgency_query:
                result["urgency_level"] = int(urgency_query[0]["UrgencyLevel"])
                result["urgency_label"] = str(urgency_query[0]["UrgencyLabel"])
        except Exception as e:
            print(f"[PROLOG] Warning — urgency query failed: {e}")

        # Get treatments filtered by growth stage
        try:
            treatment_query = list(self.prolog.query(
                f"recommend_treatment({disease_label}, {growth_stage}, "
                f"TreatmentName, Method, Frequency)"
            ))
            for t in treatment_query:
                result["treatments"].append({
                    "name": str(t["TreatmentName"]),
                    "method": str(t["Method"]),
                    "frequency": str(t["Frequency"]),
                })
        except Exception as e:
            print(f"[PROLOG] Warning — treatment query failed: {e}")

        # Get prevention actions based on weather
        try:
            prevention_query = list(self.prolog.query(
                f"recommend_prevention({disease_label}, {weather}, Action, Reason)"
            ))
            for p in prevention_query:
                result["preventions"].append({
                    "action": str(p["Action"]),
                    "reason": str(p["Reason"]),
                })
        except Exception as e:
            print(f"[PROLOG] Warning — prevention query failed: {e}")

        return result


def test_prolog_engine():
    """Quick test to verify everything works."""
    print("=" * 60)
    print("TESTING PROLOG ENGINE")
    print("=" * 60)

    expert = CropDiseaseExpert()

    # Test 1: Tomato Early Blight, vegetative stage, wet weather
    print("\n--- Test 1: Tomato Early Blight | Vegetative | Wet ---")
    result = expert.get_diagnosis("tomato_early_blight", "vegetative", "wet")
    print(f"Disease: {result['disease']}")
    print(f"Description: {result['description']}")
    print(f"Urgency: {result['urgency_label']} (Level {result['urgency_level']})")
    print(f"Treatments ({len(result['treatments'])}):")
    for i, t in enumerate(result["treatments"], 1):
        print(f"  {i}. {t['name']}: {t['method']} — {t['frequency']}")
    print(f"Preventions ({len(result['preventions'])}):")
    for i, p in enumerate(result["preventions"], 1):
        print(f"  {i}. {p['action']}")
        print(f"     Reason: {p['reason']}")

    # Test 2: Potato Late Blight, harvest stage, wet weather
    print("\n--- Test 2: Potato Late Blight | Harvest | Wet ---")
    result = expert.get_diagnosis("potato_late_blight", "harvest", "wet")
    print(f"Urgency: {result['urgency_label']}")
    print(f"Treatments ({len(result['treatments'])}):")
    for i, t in enumerate(result["treatments"], 1):
        print(f"  {i}. {t['name']}: {t['method']}")

    # Test 3: Healthy plant
    print("\n--- Test 3: Healthy Plant ---")
    result = expert.get_diagnosis("healthy", "vegetative", "normal")
    print(f"Urgency: {result['urgency_label']}")
    print(f"Description: {result['description']}")

    # Test 4: Same disease, different stage — should get different treatments
    print("\n--- Test 4: Tomato Late Blight | Seedling vs Harvest ---")
    r1 = expert.get_diagnosis("tomato_late_blight", "seedling", "normal")
    r2 = expert.get_diagnosis("tomato_late_blight", "harvest", "normal")
    print(f"Seedling treatments: {len(r1['treatments'])}")
    for t in r1["treatments"]:
        print(f"  - {t['name']}")
    print(f"Harvest treatments: {len(r2['treatments'])}")
    for t in r2["treatments"]:
        print(f"  - {t['name']}")

    print("\n" + "=" * 60)
    print("ALL TESTS COMPLETE")
    print("=" * 60)


if __name__ == "__main__":
    test_prolog_engine()
