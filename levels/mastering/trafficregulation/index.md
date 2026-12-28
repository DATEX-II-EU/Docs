# Traffic Regulation

## The Traffic Regulation model

The TrafficRegulation model provides a structure for publishing machine interpretable traffic regulations while reusing existing classes and datatypes from the DATEX II Common and LocationReferencing namespaces (see Figure 1).

### Traffic Regulation namespace dependencies

[![Traffic Regulation Namespace relations and dependencies](<https://docs.datex2.eu/images/trafficregulation/trafficregulations01.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations01.png>)

Figure 1 – Traffic Regulation Namespace relations and dependencies

### Traffic Regulation model package structure

The traffic regulation model is divided into packages as shown in Figure 2.

The packages "TrafficRegulationPublication", "PredefinedConditionPublication" and "WarningPublication" contain the respective publication classes together with the classes that structure the content of these publications. The package "Classes" contains the sub-packages "TrafficRegulationOrder", "TrafficRegulation", "Condition", "TypeOfRegulation" and "Warning", which are described in the following sections. Enumerations and data types are contained in the packages "Enumerations" and "DataTypes".

[![Traffic Regulation model package structure](<https://docs.datex2.eu/images/trafficregulation/trafficregulations02.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations02.png>)

Figure 2 – Traffic Regulation model package structure

## The "TrafficRegulationPublication" package

[![TrafficRegulationPublication class diagram](<https://docs.datex2.eu/images/trafficregulation/trafficregulations03.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations03.png>)

Figure 3 – "TrafficRegulationPublication" class diagram

This is the top-level package of the "TrafficRegulation" model and contains the "TrafficRegulationPublication" class, which is a specialisation of the "PayloadPublication" class and hence forms the top of the hierarchy of the traffic regulation publication sub-model.

A "TrafficRegulationPublication" may be composed of one or more of the following five classes (each at most once) specifying different ways of publishing traffic regulations:

- "TrafficRegulationsFromCompetentAuthorities": Traffic regulations that are issued by a competent authority.
- "TrafficRegulationsByAuthorisedActors": Traffic regulations from an actor that has received a general permission from a competent authority.
- "AdHocTrafficRegulations": Traffic regulations implemented by road operators without formal order due to urgent safety requirements.
- "DynamicTrafficRegulations": Traffic regulations, often dynamically changeable, implemented by means of an automated or controllable technical system.
- "TrafficRegulationsWithoutTrafficRegulationOrder": Traffic regulations that are not issued by a traffic regulation order.

In addition, a "TrafficRegulationPublication" may reference one or more "PredefinedConditionPublication" instances, whose predefined conditions can be reused within the published traffic regulations (see "ConditionReference" in section "The "Condition" package").

Besides the "TrafficRegulationPublication", the TrafficRegulation namespace defines two further specialisations of "PayloadPublication":

- "PredefinedConditionPublication": a publication of one or more "PredefinedCondition" instances (versioned identifiable conditions) that can be referenced from traffic regulations.
- "WarningPublication": a publication of warnings that are not subject to a traffic regulation (see section "The "Warning" package").

The classes for the different ways of publishing traffic regulations listed above are part of the "TrafficRegulationPublication" package as well (see Figure 3) and are described in more detail in the following.

### Traffic Regulations from Competent Authorities

Traffic regulations from competent authorities (see Figure 3) are published through a traffic regulation order. Therefore, the class "TrafficRegulationsFromCompetentAuthorities" is composed of one or more "TrafficRegulationOrder" instances, which are described in section "The "TrafficRegulationOrder" package".

### Traffic Regulations by Authorised Actors and Ad Hoc Traffic Regulations

The class "TrafficRegulationsByAuthorisedActors" (see Figure 3) defines traffic regulations that may be implemented by authorised actors in urgent or safety-relevant situations. These actors are authorised by a traffic regulation order to implement traffic regulations without exact specification of when they are activated or deactivated. An "ActivatedRegulation" contains one or more implemented traffic regulations.

The "AdHocTrafficRegulations" (see Figure 3) class is a container for traffic regulations that are implemented by an actor that has received a general permission to implement traffic regulations in urgent, safety related situations (e.g. a road operator in case of road damage requiring urgent response). An "AdHocTrafficRegulation" contains one or more traffic regulations.

### Dynamic Traffic Regulations

Dynamic traffic regulations are often dynamically changeable and implemented by means of an automated or controllable technical system.

The "DynamicTrafficRegulations" class (see Figure 3) is a container for one or more "DynamicTrafficRegulation" instances, which may state the issuing authority and are either a "DynamicTrafficManagement" or "TrafficSignals". The latter is a hook to CEN EN 16157-9, i.e. an abstract class that may be extended by a dedicated model for traffic signal state and timing. A "DynamicTrafficManagement" class instance may be composed of traffic regulations.

## The "TrafficRegulationOrder" package

The "TrafficRegulationOrder" package (see Figure 4) contains the "TrafficRegulationOrder" class and its specialisation "TemporaryTrafficRegulationOrder". Each traffic regulation order is identified by a "regulationId", names the issuing authority and states its lifecycle status (e.g. planned, made and implemented, withdrawn); optionally, a description and one or more reasons for the regulation can be given. Each traffic regulation order may be composed of the following elements:

- An optional "LegalBasis" defined by name, version, and date of the legal document.
- An optional "implementedLocation" and/or "locationByOrder" defining the overall location of the traffic regulations contained in the traffic regulation order.
- An optional "implementedValidity" and/or "validityByOrder" defining the overall time validity of the traffic regulations contained in the traffic regulation order.
- One or more "TrafficRegulation" instances defining the regulations that are issued via the traffic regulation order, which are described in detail in the following.

A "TemporaryTrafficRegulationOrder" is a specialisation of "TrafficRegulationOrder" that may reference one or more traffic regulation orders that are overruled by it.

[![TrafficRegulationOrder class diagram](<https://docs.datex2.eu/images/trafficregulation/trafficregulations04.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations04.png>)

Figure 4 – "TrafficRegulationOrder" class diagram

## The "TrafficRegulation" package

A "TrafficRegulation" (see Figure 5) has an optional activation "status" and is composed of the following elements:

- Any number of "TypeOfRegulation" instances defining the regulations that apply (see section "The "TypeOfRegulation" package").
- An optional condition (which may itself be a set of conditions) under which the traffic regulation applies defined by the Condition model (see Figure 6).
- Any number of corresponding road signs, each either a "MainSign" or a "SupplementaryPanel". A road sign may be described by a picture or URL, a national sign identifier, a textual description, the location(s) of the sign and a pictogram identification according to the EN ISO 14823-1 Graphic Data Dictionary ("GddPictogramIdentification": country, service category and pictogram category code).
- Information on available permits ("PermitInformation") that exempts the permit owner from the traffic regulation, including the type of permit, how and where to obtain it, its maximum duration, the minimum time to next entry, the locations of registration machines and, if applicable, the fee to be paid ("PermitSubjectToFee").

[![TrafficRegulation class diagram](<https://docs.datex2.eu/images/trafficregulation/trafficregulations05.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations05.png>) Figure 5 - "TrafficRegulation" class diagram

## The "Condition" package

The "Condition" model (see Figure 6) offers to define an arbitrarily complex set of bitwise operations using the operators and, or and xor as well as negation. The abstract "Condition" class can be specialised in one of the following ways:

- "RoadCondition",
- "OccupantCondition",
- "DriverCondition",
- "AccessCondition",
- "LocationCondition",
- "TimeValidityCondition",
- "VehicleCondition",
- "NonVehicularRoadUserCondition",
- "RequiredPermitCondition",
- "StandingOrParkingCondition",
- "TunnelCategoryCondition",
- "WeatherCondition",
- "ConditionReference",

as well as the "ConditionSet" class, which can be used to specify a combination of conditions. Besides the here listed classes, additional specializations of the "Condition" class are added in the "ControlledZone" model that are only relevant for defining conditions for controlled zones. Each "ConditionSet" contains a collection of "Condition" specialisations and an operator (and, or, xor), which connects the conditions. A "Condition" can also be negated by setting the "negate" attribute to "true", which means that the condition is exempted. For dynamic conditions, the optional "active" attribute indicates whether the condition is currently active ("true") or inactive ("false"). Furthermore, the legal basis where the applicability characteristics or exemptions are specified can be given for each condition by an optional "LegalBasis" (name, version and date of the legal document).

A "ConditionReference" refers to a "PredefinedCondition" published in a "PredefinedConditionPublication". This allows conditions that are used in many traffic regulations to be defined once and reused by reference.

[![Condition class diagram](<https://docs.datex2.eu/images/trafficregulation/trafficregulations06.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations06.png>)

Figure 6 - "Condition" class diagram

## The "TypeOfRegulation" package

Figure 7 shows the above mentioned "TypeOfRegulation" model, which specifies different types of traffic regulations. The abstract class may be instantiated by the following classes:

- "Warning": see section "The "Warning" package"
- "ProhibitionOfOvertaking": an overtaking ban, optionally specifying the vehicles that must not be overtaken and the vehicles that are permitted to overtake
- "RushHourLaneRestriction": restriction of the rush hour lane (e.g. clear rush hour lane)
- "HardShoulderRunningRestriction": restriction of hard shoulder running (e.g. clear hard shoulder, hard shoulder open to traffic)
- "MinimumDistanceRestriction": specification of a minimum distance between two vehicles
- "DirectionRestriction": restriction of the direction in which the vehicle may travel and information on who to respect when following the specified direction
- "AccessRestriction": access restrictions (e.g. no entry, no passing without stopping, restricted access)
- "SpeedLimit": speed limits; the abstract class is specialised by "MaxSpeedLimit", "CompulsoryMinSpeed" and "AdvisorySpeed", each specifying a numerical value and a unit of speed, and by "WalkingSpeed"
- "AlternateRoadOrCarriagewayOrLaneLayout": specification of alternate layouts for roads, carriageways or lanes (e.g. closed, deviated to hard shoulder, merged to left), optionally with the location of the new layout and an associated speed limit
- "StandingOrParkingControl": standing and/or parking restrictions or permissions, optionally with permitted standing or parking time and an indication of paid parking (e.g. no standing for more than two minutes)
- "PriorityRule": different priority rules (e.g. give way to oncoming vehicle, priority at next junction), optionally specifying the vehicles to give way to
- "MandatoryRoadOrCarriagewayOrLaneUsage": mandatory roads or carriageways or lanes (e.g. mandatory bus road or carriageway or lane)
- "Rerouting": specification of rerouting

[![TypeOfRegulation class diagram](<https://docs.datex2.eu/images/trafficregulation/trafficregulations07.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations07.png>)

Figure 7 –"TypeOfRegulation" class diagram

## The "Warning" package

The "Warning" package (see Figure 8) specifies four different types of warnings. The abstract class shall be instantiated by one of the following classes:

- "TrafficAhead": warnings for traffic ahead (e.g. traffic queues)
- "SteepHill": steep hill warnings
- "RoadWarning": warnings concerning the road or the condition of the road (e.g. road narrows both sides, slippery road)
- "AmbientWarning": warnings about ambient factors (e.g. falling rocks)

As warnings are not subject to traffic regulation orders in all countries, they can also be published independently of a traffic regulation by means of a "WarningPublication". It contains one or more "WarningWithoutRegulation" instances, each composed of one or more warnings, an optional condition and any number of corresponding road signs.

[![Warning class diagram](<https://docs.datex2.eu/images/trafficregulation/trafficregulations08.png>)](<https://docs.datex2.eu/images/trafficregulation/trafficregulations08.png>)

Figure 8 – "Warning" class diagram
