%% ============================================================
%% Smart Crop Disease Detector — PROLOG Knowledge Base
%% File: knowledge_base.pl
%% AI2704 — Programming for AI — Spring 2026
%% ============================================================

%% ------------------------------------------------------------
%% SECTION 1: DISEASE INFORMATION
%% disease_info(Disease, CropType, Description, SpreadRate)
%% SpreadRate: slow, moderate, fast
%% ------------------------------------------------------------

disease_info(tomato_early_blight, tomato,
    'Fungal disease causing dark concentric rings on older leaves',
    moderate).

disease_info(tomato_late_blight, tomato,
    'Aggressive fungal disease causing water-soaked lesions that rapidly kill foliage',
    fast).

disease_info(tomato_leaf_mold, tomato,
    'Fungal infection causing yellow patches on upper leaf surface and olive-green mold beneath',
    moderate).

disease_info(potato_early_blight, potato,
    'Fungal disease causing brown spots with target-like rings on potato leaves',
    moderate).

disease_info(potato_late_blight, potato,
    'Devastating fungal disease causing dark water-soaked patches that destroy tubers',
    fast).

disease_info(corn_common_rust, corn,
    'Fungal disease producing small reddish-brown pustules on both leaf surfaces',
    moderate).

disease_info(corn_northern_leaf_blight, corn,
    'Fungal disease causing long elliptical gray-green lesions on corn leaves',
    slow).

disease_info(wheat_leaf_rust, wheat,
    'Fungal disease causing small orange-brown pustules scattered on wheat leaves',
    fast).

disease_info(wheat_septoria, wheat,
    'Fungal disease causing tan lesions with dark borders on wheat leaves',
    moderate).

disease_info(healthy, any, 'No disease detected', none).


%% ------------------------------------------------------------
%% SECTION 2: TREATMENTS
%% treatment(Disease, TreatmentName, Method, ApplicationFrequency)
%% ------------------------------------------------------------

%% Tomato Early Blight
treatment(tomato_early_blight, chlorothalonil_spray,
    'Apply chlorothalonil fungicide spray to all affected and surrounding plants',
    'Every 7-10 days').
treatment(tomato_early_blight, copper_fungicide,
    'Apply copper-based fungicide as a protective barrier on leaves',
    'Every 7 days').
treatment(tomato_early_blight, remove_infected_leaves,
    'Carefully remove and destroy all leaves showing dark ring symptoms',
    'Immediately upon detection').
treatment(tomato_early_blight, mulching,
    'Apply thick organic mulch around base to prevent soil splash onto lower leaves',
    'Once after detection').

%% Tomato Late Blight
treatment(tomato_late_blight, metalaxyl_spray,
    'Apply metalaxyl-based systemic fungicide immediately to stop rapid spread',
    'Every 5-7 days').
treatment(tomato_late_blight, destroy_infected_plants,
    'Remove and burn severely infected plants to prevent spore spread to neighbours',
    'Immediately').
treatment(tomato_late_blight, copper_fungicide,
    'Apply copper hydroxide spray as protective treatment on remaining healthy plants',
    'Every 5 days').

%% Tomato Leaf Mold
treatment(tomato_leaf_mold, improve_ventilation,
    'Increase spacing between plants and prune lower branches to improve air flow',
    'Once after detection').
treatment(tomato_leaf_mold, reduce_humidity,
    'Avoid overhead watering and water at base of plants early in the morning',
    'Ongoing practice').
treatment(tomato_leaf_mold, fungicide_spray,
    'Apply mancozeb or chlorothalonil fungicide to affected plants',
    'Every 7-10 days').

%% Potato Early Blight
treatment(potato_early_blight, mancozeb_spray,
    'Apply mancozeb fungicide to all potato plants in the affected area',
    'Every 7-10 days').
treatment(potato_early_blight, remove_infected_foliage,
    'Remove and destroy lower leaves showing brown target-spot symptoms',
    'Immediately upon detection').
treatment(potato_early_blight, crop_rotation,
    'Plan to rotate potatoes with non-solanaceous crops next season',
    'Next planting season').

%% Potato Late Blight
treatment(potato_late_blight, metalaxyl_spray,
    'Apply metalaxyl or cymoxanil systemic fungicide to stop rapid infection',
    'Every 5-7 days').
treatment(potato_late_blight, destroy_infected_plants,
    'Remove and burn all severely infected plants and nearby volunteer potatoes',
    'Immediately').
treatment(potato_late_blight, harvest_early,
    'If tubers are near maturity, harvest immediately before blight reaches them',
    'Within 48 hours if applicable').

%% Corn Common Rust
treatment(corn_common_rust, triazole_fungicide,
    'Apply triazole-based fungicide such as propiconazole to infected corn',
    'Every 10-14 days').
treatment(corn_common_rust, remove_infected_leaves,
    'Remove heavily rusted lower leaves to reduce spore load',
    'Immediately upon detection').
treatment(corn_common_rust, resistant_varieties,
    'Plan to use rust-resistant corn varieties for next planting cycle',
    'Next planting season').

%% Corn Northern Leaf Blight
treatment(corn_northern_leaf_blight, strobilurin_fungicide,
    'Apply strobilurin-based fungicide at first sign of gray-green lesions',
    'Every 14 days').
treatment(corn_northern_leaf_blight, remove_crop_debris,
    'Remove and destroy all corn residue after harvest to eliminate overwintering fungus',
    'After harvest').
treatment(corn_northern_leaf_blight, crop_rotation,
    'Rotate corn with non-grass crops for at least one season',
    'Next planting season').

%% Wheat Leaf Rust
treatment(wheat_leaf_rust, propiconazole_spray,
    'Apply propiconazole fungicide immediately to slow rust spread across the field',
    'Every 10-14 days').
treatment(wheat_leaf_rust, tebuconazole_spray,
    'Apply tebuconazole as an alternative systemic fungicide for rust control',
    'Every 10-14 days').
treatment(wheat_leaf_rust, resistant_varieties,
    'Switch to rust-resistant wheat cultivars for the next sowing',
    'Next planting season').

%% Wheat Septoria
treatment(wheat_septoria, azoxystrobin_spray,
    'Apply azoxystrobin fungicide to control septoria leaf blotch spread',
    'Every 14 days').
treatment(wheat_septoria, remove_crop_debris,
    'Remove and burn infected wheat stubble after harvest',
    'After harvest').
treatment(wheat_septoria, seed_treatment,
    'Use treated seeds with fungicide coating for next planting season',
    'Next planting season').


%% ------------------------------------------------------------
%% SECTION 3: GROWTH STAGE CONSTRAINTS
%% stage_safe(TreatmentName, GrowthStage)
%% Defines which treatments are safe at which growth stage
%% ------------------------------------------------------------

%% Chemical treatments — generally safe at vegetative/flowering, risky at harvest
stage_safe(chlorothalonil_spray, seedling).
stage_safe(chlorothalonil_spray, vegetative).
stage_safe(chlorothalonil_spray, flowering).

stage_safe(copper_fungicide, seedling).
stage_safe(copper_fungicide, vegetative).
stage_safe(copper_fungicide, flowering).
stage_safe(copper_fungicide, harvest).

stage_safe(metalaxyl_spray, vegetative).
stage_safe(metalaxyl_spray, flowering).

stage_safe(mancozeb_spray, seedling).
stage_safe(mancozeb_spray, vegetative).
stage_safe(mancozeb_spray, flowering).

stage_safe(triazole_fungicide, vegetative).
stage_safe(triazole_fungicide, flowering).

stage_safe(strobilurin_fungicide, vegetative).
stage_safe(strobilurin_fungicide, flowering).

stage_safe(propiconazole_spray, vegetative).
stage_safe(propiconazole_spray, flowering).

stage_safe(tebuconazole_spray, vegetative).
stage_safe(tebuconazole_spray, flowering).

stage_safe(azoxystrobin_spray, vegetative).
stage_safe(azoxystrobin_spray, flowering).

stage_safe(fungicide_spray, vegetative).
stage_safe(fungicide_spray, flowering).

%% Physical/mechanical treatments — safe at all stages
stage_safe(remove_infected_leaves, seedling).
stage_safe(remove_infected_leaves, vegetative).
stage_safe(remove_infected_leaves, flowering).
stage_safe(remove_infected_leaves, harvest).

stage_safe(remove_infected_foliage, seedling).
stage_safe(remove_infected_foliage, vegetative).
stage_safe(remove_infected_foliage, flowering).
stage_safe(remove_infected_foliage, harvest).

stage_safe(destroy_infected_plants, seedling).
stage_safe(destroy_infected_plants, vegetative).
stage_safe(destroy_infected_plants, flowering).
stage_safe(destroy_infected_plants, harvest).

stage_safe(mulching, seedling).
stage_safe(mulching, vegetative).
stage_safe(mulching, flowering).
stage_safe(mulching, harvest).

stage_safe(improve_ventilation, seedling).
stage_safe(improve_ventilation, vegetative).
stage_safe(improve_ventilation, flowering).
stage_safe(improve_ventilation, harvest).

stage_safe(reduce_humidity, seedling).
stage_safe(reduce_humidity, vegetative).
stage_safe(reduce_humidity, flowering).
stage_safe(reduce_humidity, harvest).

stage_safe(harvest_early, harvest).

%% Planning treatments — always safe (future action)
stage_safe(crop_rotation, seedling).
stage_safe(crop_rotation, vegetative).
stage_safe(crop_rotation, flowering).
stage_safe(crop_rotation, harvest).

stage_safe(resistant_varieties, seedling).
stage_safe(resistant_varieties, vegetative).
stage_safe(resistant_varieties, flowering).
stage_safe(resistant_varieties, harvest).

stage_safe(remove_crop_debris, harvest).

stage_safe(seed_treatment, seedling).
stage_safe(seed_treatment, vegetative).
stage_safe(seed_treatment, flowering).
stage_safe(seed_treatment, harvest).


%% ------------------------------------------------------------
%% SECTION 4: WEATHER-BASED PREVENTION RULES
%% prevention(Disease, WeatherCondition, Action, Reason)
%% ------------------------------------------------------------

prevention(tomato_early_blight, wet,
    'Apply preventive copper spray to all tomato plants in the area',
    'Wet conditions accelerate early blight fungal spore spread').
prevention(tomato_early_blight, normal,
    'Monitor lower leaves closely for early ring-shaped lesions',
    'Moderate moisture can still support early blight development').

prevention(tomato_late_blight, wet,
    'Apply preventive metalaxyl spray to all tomato and potato crops nearby',
    'Late blight spreads explosively in wet and cool conditions').
prevention(tomato_late_blight, normal,
    'Inspect all tomato plants for water-soaked patches every 2-3 days',
    'Late blight can emerge even in moderate humidity').

prevention(tomato_leaf_mold, wet,
    'Improve greenhouse ventilation and reduce watering immediately',
    'High humidity is the primary driver of leaf mold outbreaks').
prevention(tomato_leaf_mold, normal,
    'Maintain good air circulation between plants',
    'Moderate humidity can support leaf mold in dense plantings').

prevention(potato_early_blight, wet,
    'Apply preventive mancozeb spray to all potato crops in the field',
    'Wet conditions promote rapid spread of early blight in potatoes').
prevention(potato_early_blight, dry,
    'Continue regular monitoring but risk is lower in dry conditions',
    'Dry weather slows early blight but does not eliminate it').

prevention(potato_late_blight, wet,
    'Begin emergency preventive spraying on ALL potato and tomato crops nearby',
    'Potato late blight caused the Irish Famine — wet conditions make it devastating').
prevention(potato_late_blight, normal,
    'Increase inspection frequency to daily for all potato fields',
    'Late blight can appear suddenly even in moderate conditions').

prevention(corn_common_rust, wet,
    'Apply preventive fungicide to corn fields near the infected area',
    'Rust spores spread rapidly through wind and rain splash').
prevention(corn_common_rust, dry,
    'Monitor but risk is reduced in dry conditions',
    'Dry weather suppresses rust spore germination').

prevention(corn_northern_leaf_blight, wet,
    'Apply preventive strobilurin spray to nearby corn plantings',
    'Cool wet weather drives northern leaf blight epidemics').

prevention(wheat_leaf_rust, wet,
    'Apply preventive propiconazole spray to entire wheat field',
    'Wet conditions cause explosive wheat rust spread across fields').
prevention(wheat_leaf_rust, normal,
    'Scout field borders first as rust often enters from edges',
    'Rust spores can travel long distances on wind').

prevention(wheat_septoria, wet,
    'Apply preventive azoxystrobin to wheat fields in the area',
    'Septoria thrives in prolonged wet and cool conditions').
prevention(wheat_septoria, normal,
    'Monitor lower leaves where septoria typically appears first',
    'Moderate conditions can support septoria development').


%% ------------------------------------------------------------
%% SECTION 5: URGENCY CLASSIFICATION
%% urgency(Disease, SpreadRate, UrgencyLevel, UrgencyLabel)
%% ------------------------------------------------------------

urgency(Disease, fast, 3, 'URGENT INTERVENTION') :-
    disease_info(Disease, _, _, fast).

urgency(Disease, moderate, 2, 'TREAT NOW') :-
    disease_info(Disease, _, _, moderate).

urgency(Disease, slow, 1, 'MONITOR') :-
    disease_info(Disease, _, _, slow).

urgency(healthy, none, 0, 'NO ACTION NEEDED') :-
    disease_info(healthy, _, _, none).


%% ------------------------------------------------------------
%% SECTION 6: MAIN REASONING RULES
%% These are the rules Python will query via pyswip
%% ------------------------------------------------------------

%% Get all treatments safe for the current growth stage
recommend_treatment(Disease, GrowthStage, TreatmentName, Method, Frequency) :-
    treatment(Disease, TreatmentName, Method, Frequency),
    stage_safe(TreatmentName, GrowthStage).

%% Get prevention actions based on weather
recommend_prevention(Disease, Weather, Action, Reason) :-
    prevention(Disease, Weather, Action, Reason).

%% Get urgency level for a disease
get_urgency(Disease, UrgencyLevel, UrgencyLabel) :-
    disease_info(Disease, _, _, SpreadRate),
    urgency(Disease, SpreadRate, UrgencyLevel, UrgencyLabel).

%% Get disease description
get_disease_info(Disease, CropType, Description) :-
    disease_info(Disease, CropType, Description, _).

%% Full diagnosis query — combines everything
full_diagnosis(Disease, GrowthStage, Weather, Result) :-
    get_urgency(Disease, UrgencyLevel, UrgencyLabel),
    findall(
        treatment(TName, Method, Freq),
        recommend_treatment(Disease, GrowthStage, TName, Method, Freq),
        Treatments
    ),
    findall(
        prevention(Action, Reason),
        recommend_prevention(Disease, Weather, Action, Reason),
        Preventions
    ),
    Result = diagnosis(UrgencyLevel, UrgencyLabel, Treatments, Preventions).
