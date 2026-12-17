from typing import Dict, Any, Optional
from preprocessing.image_processor import (
    validate_and_load_image,
    preprocess_for_inference,
    assess_image_quality,
    ImagePreprocessingError
)
from models.architecture import CropDiseaseClassifierModel
from recommendations.advisory_engine import get_disease_recommendations

CONFIDENCE_THRESHOLD = 0.60  # Require at least 60% probability for a definitive diagnosis
MARGIN_THRESHOLD = 0.15      # Require at least 15% probability gap over 2nd-best class

# Singleton model instance
_model_instance: Optional[CropDiseaseClassifierModel] = None


def get_model() -> CropDiseaseClassifierModel:
    global _model_instance
    if _model_instance is None:
        _model_instance = CropDiseaseClassifierModel()
    return _model_instance


def _uncertain_response(confidence: float, reason: str, all_probs: Dict[str, float], model_version: str, model_type: Optional[str]) -> Dict[str, Any]:
    rec_action = "Retake a clear, well-focused close-up photo showing distinct leaf symptoms in daylight, or consult your local Krishi Vigyan Kendra (KVK) officer."
    return {
        "success": True,
        "crop": "Unknown",
        "disease": "Uncertain / Inconclusive",
        "confidence": round(confidence * 100, 1),
        "is_uncertain": True,
        "severity": "Unknown",
        "model_version": model_version,
        "model_type": model_type,
        "message": reason,
        "symptoms": [
            reason,
            "Possible non-leaf photo, blur, shadow, or multiple overlapping symptoms"
        ],
        "recommended_action": rec_action,
        "recommendations": [rec_action],
        "prevention": "Capture sharp daylight photographs of an individual leaf against a plain background.",
        "top_probabilities": {k: round(v * 100, 1) for k, v in sorted(all_probs.items(), key=lambda x: x[1], reverse=True)[:3]}
    }


def classify_crop_disease(image_bytes: bytes, language: str = "en") -> Dict[str, Any]:
    """
    Full pipeline: Validation -> Quality/OOD Check -> Model Inference -> Confidence Calibration -> Agronomic Advisory.
    """
    pil_image = validate_and_load_image(image_bytes)
    quality = assess_image_quality(pil_image)
    input_tensor = preprocess_for_inference(pil_image)

    model = get_model()
    top_class, confidence, all_probs = model.predict(input_tensor)
    model_version = getattr(model, "model_version", "2.0.0-mobilenetv2")
    model_type = getattr(model, "model_type", None)

    sorted_probs = sorted(all_probs.values(), reverse=True)
    margin = (sorted_probs[0] - sorted_probs[1]) if len(sorted_probs) > 1 else sorted_probs[0]

    if not quality["is_valid_visual"]:
        return _uncertain_response(0.0, str(quality["reason"]), all_probs, model_version, model_type)

    if confidence < CONFIDENCE_THRESHOLD or margin < MARGIN_THRESHOLD:
        reason = (
            "The image could not be classified with sufficient certainty. Please provide a clearer close-up photograph of a crop leaf in daylight."
            if confidence < CONFIDENCE_THRESHOLD
            else "Visual symptoms overlap closely between multiple conditions. Confirm with leaf underside checks or local KVK guidance."
        )
        return _uncertain_response(confidence, reason, all_probs, model_version, model_type)

    advisory = get_disease_recommendations(top_class, language=language)

    return {
        "success": True,
        "crop": advisory["crop"],
        "disease": advisory["disease"],
        "raw_class": top_class,
        "scientific_name": advisory.get("scientific_name", ""),
        "confidence": round(confidence * 100, 1),
        "is_uncertain": False,
        "severity": advisory["severity"],
        "model_version": model_version,
        "model_type": model_type,
        "symptoms": advisory["symptoms"],
        "recommended_action": advisory["recommended_action"],
        "recommendations": [advisory["recommended_action"]],
        "prevention": advisory["prevention"],
        "top_probabilities": {k: round(v * 100, 1) for k, v in sorted(all_probs.items(), key=lambda x: x[1], reverse=True)[:3]}
    }
