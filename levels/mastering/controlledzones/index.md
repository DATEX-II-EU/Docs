# Controlled Zone publications

## The ControlledZone model

The ControlledZone model provides a structure for publishing information on controlled zones. The model reuses existing classes and datatypes from the DATEX II Common, LocationReferencing, Facilities and TrafficRegulation namespaces (see Figure 1).

### ControlledZone namespace dependencies

[![ControlledZone Namespace relations and dependencies](<https://docs.datex2.eu/images/controlledzones/controlledzone01.png>)](<https://docs.datex2.eu/images/controlledzones/controlledzone01.png>)

Figure 1 – ControlledZone Namespace relations and dependencies

### ControlledZone model package structure

The controlled zone model is divided into packages as shown in Figure 2.

The package "ControlledZonePublication" contains the two publication classes "ControlledZoneTablePublication" and "DynamicActivationStatusPublication" together with the "ControlledZoneTable" class and the classes describing activation statuses. The package "Classes" contains the "ControlledZone" class and the classes describing it, i.e. "ControlledZoneSummary", "AlternativeMobilityOptions", "ControlledZoneRegulation" and "Penalty", as well as the additional condition classes. Enumerations are contained in the package "Enumerations".

[![ControlledZone model package structure](<https://docs.datex2.eu/images/controlledzones/controlledzone02.png>)](<https://docs.datex2.eu/images/controlledzones/controlledzone02.png>)

Figure 2 – ControlledZone model package structure

## The "ControlledZonePublication" package

The controlled zone model has two different entry points. On the one hand, a "ControlledZoneTable" containing any number of "ControlledZone" instances (controlled zones for Urban Vehicle Access Regulations (UVAR) are listed in the role "uvarZone", all other controlled zones in the role "controlledZone") can be published using the "ControlledZoneTablePublication" class (see Figure 3). On the other hand, activation statuses of controlled zones can be published in a "DynamicActivationStatusPublication" by referencing controlled zones that have already been published in a "ControlledZoneTablePublication". A "ControlledZone" may indicate the publication from which its dynamic activation statuses can be obtained (attribute "dynamicActivationPublicationSource"). The abstract class "ActivationStatus", which specifies the activation time, the activation version time and the validity of an activation, is used to describe whether a controlled zone as a whole is activated (class "ControlledZoneActivation"), whether the activation is due to a predefined condition (class "PredefinedConditionActivation") or whether the activation is defined ad-hoc (class "NonPredefinedConditionActivation"). Both publications may reference one or more "PredefinedConditionPublication" instances from the "TrafficRegulation" model, whose predefined conditions are used for the activation. It is also possible to activate individual traffic regulations inside one "ControlledZone" (class "TrafficRegulationActivation").

[!["ControlledZonePublication" class diagram](<https://docs.datex2.eu/images/controlledzones/controlledzone03.png>)](<https://docs.datex2.eu/images/controlledzones/controlledzone03.png>)

Figure 3 – "ControlledZonePublication" class diagram

## The "Classes" package

A "ControlledZone" may be implemented in two different ways.

Firstly, the "ControlledZone" may be implemented by a "TrafficRegulationOrder", connecting the "ControlledZone" model to the "TrafficRegulation" model (see Figure 4). Besides the traffic regulation order, a "ControlledZone" may also contain general information describing the controlled zone (e.g. name, type of controlled zone, description and a summary with city name, informal name, a URL for further information and a location for display), its activation type (permanent or dynamically activated) and current status, as well as alternative mobility options and tariff information (class "Rates" from the "Facilities" namespace).

Alternatively – e.g. if the controlled zone is not implemented by a traffic regulation order – the traffic regulations of a "ControlledZone" can be defined as "ControlledZoneRegulation" instances. The "ControlledZoneRegulation" class is a specialisation of the "TrafficRegulation" class from the "TrafficRegulation" model and therefore inherits all model elements from its super class (see Figure 4). Besides these, it is also composed of the following additional elements:

- "Penalty": A penalty for violating the traffic regulation defined by an amount and a description.
- "enforcementMethodType": The methods used to enforce the controlled zone regulation (e.g. camera, manual sticker inspection, checking vehicle papers, mobile licence plate controls).

[!["ControlledZone" class diagram](<https://docs.datex2.eu/images/controlledzones/controlledzone04.png>)](<https://docs.datex2.eu/images/controlledzones/controlledzone04.png>)

Figure 4 – "ControlledZone" class diagram

Besides the "Condition" classes that are defined in the "TrafficRegulation" model, further conditions are required for controlled zones (see Figure 5). Thus, the "ControlledZone" model adds the following classes to the "Condition" model of the "TrafficRegulation" namespace:

- "RetrofittingCondition": information on whether retrofitting is possible, optionally with a URL for further information
- "NonCodableCondition": specification of conditions that are not covered by the condition model by giving a description of the condition and a type, which corresponds to the existing condition classes (e.g., VehicleCondition)
- "TariffCondition": an indicator whether a tariff is paid
- "PeriodCondition": conditions for one or more time periods

This way, using either the "ControlledZoneRegulation" alone, or a combination of the "TrafficRegulation" and "ControlledZone" models, all the features of controlled zones can be represented.

[!["ControlledZoneCondition" class diagram](<https://docs.datex2.eu/images/controlledzones/controlledzone05.png>)](<https://docs.datex2.eu/images/controlledzones/controlledzone05.png>)

Figure 5 – "ControlledZoneCondition" class diagram
