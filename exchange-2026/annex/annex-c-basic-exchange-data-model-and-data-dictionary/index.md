# Annex C (normative) Basic exchange data model and data dictionary

## C.1 Overall presentation

The described data model is based on a UML methodology that is independent from any technical platform.

Whenever exchange features as session management, link monitoring are needed some extra information need to be conveyed among supplier and client to enable control and reliable exchange management. The basic exchange data model describes the more common data needed to implement the exchange features supported by the different exchange patterns.

As in specific contexts, more than one information payload need to be exchanged, this model further allows to exchange multiple payloads based on such extra exchange requirements.

This model is suggested to implement minumum exchange information and to enable interoperability among exchange interfaces which implement the same exchange pattern, but may not be needed for specific simplified platform specific models implicitely assuming the few mandatory data defined in the model (e.g. supplier identification, protocol type, protocol version, exchange status).

> [!NOTE]
>
> The diagrams describe classes with stereotypes based on DATEX II methodology for DATEX II v3

## C.2 Basic exchange data model

### C.2.1 Overview

Exchange data model is used to convey information which is needed to manage exchange features such as information management, session management, link monitoring.

Further information is needed to manage CIS.

### C.2.2 The MessageContainer class diagram

[![The MessageContainer class diagram](<https://docs.datex2.eu/exchange-2026/images/image042.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image042.jpg>)

Figure C.1 - The MessageContainer class diagram

A MessageContainer class is introduced to allow delivery of further information besides payload such as:

- Exchange Information: which is needed to manage exchange feature such as session management and link monitoring and error management.
- Information management related information.
- Collaborative ITS Services information.

Information management and CIS Information linked classes are optional, while minimum Exchange Information is to be managed e.g. to convey information about the used protocol and version and supplier identification as exchange responsibility. Other constraints on implementation depending on different FEP+EP which implement the exchange and its features, e.g. exchange dynamic information attributes will be mandatory in a FEP+EP which wants to implement session management, such as Stateful Push FEP+EP.

The MessageContainer class also allows conveying multiple payloads within a single exchanged message.

### C.2.3 The ExchangeInformation class diagram

[![ExchangeInformation class diagram](<https://docs.datex2.eu/exchange-2026/images/image043.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image043.jpg>)

Figure C.2 - ExchangeInformation class diagram

Exchange Information is used to convey information about exchange environment such as:

- Exchange Context, which is implied by supplier and client(s) identification represented as exchange agent which may be associated to an external international identifier, the type of protocol which is defined to be used in exchanging data, the implemented version of this protocol, the operating mode and update method used in the data delivery exchange.
- Subscription with its period validity information and delivery frequence. An external enhanced validity may support more information such as recurring periodic validity for specific time intervals within specific days.
- Dynamic Information: such as exchange status and return status (within a set of predefined exchanged status and return status enumeration lists and their reason) and SessionID for exchange patterns which manages sessions. Sequencing number for synchronisation purposes and a Boolean information about payload completion enable large dataset handling features available in some exchange pattern.
- Return Information is used in return messages to convey a first information about information delivery and cis request exchange and also to send back special request to manage such as snapshot synchronisation.

Exchange context is mostly implicit in subscription contract but it is instantiated to simplify or enable application level check for some communication features such as supplier and client identification, authentication, authorisation, which can only be implemented in a reliable way based on communication layers.

In Dynamic information the attribute exchangeStatus is the only mandatory information, but as this status may be not managed its value can be set to "undefined". Other information will be de facto mandatory whenever needed to be managed in specific FEP+EP, e.g. in case of session management feature implementation SessionID attribute in class SessionInformation will be needed to be managed.

### C.2.4 The InformationManagement class diagram

[![InformationManagement class diagram](<https://docs.datex2.eu/exchange-2026/images/image044.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image044.jpg>)

Figure C.3 - InformationManagement class diagram

InformationManagement class allows delivering information management data: as defined in Annex F for life cycle information only valid information is managed in the payload, whenever an element ends its life cycle, i.e. being closed or cancelled, it is no longer conveyed in the payload and information management is to be delivered to manage closures or cancellation of such elements.

These closed and cancelled elements are conveyed linked through InformationManagedResourceList class and are addressed by ElementReference class which allows identification of the element by its reference or versioned reference, specifying its managementStatus, i.e. closed or cancelled.

### C.2.5 The CISInformation class diagram

[![The CISInformation class diagram](<https://docs.datex2.eu/exchange-2026/images/image045.jpg>)](<https://docs.datex2.eu/exchange-2026/images/image045.jpg>)

Figure C.4 - The CISInformation class diagram

With reference to Annex G Collaborative ITS Services transform the vision of supplier and client in service provider and service requester: CISInformation conveys in the data model the information needed to implement service request and service feedback as described to be exchanged between service provider and service requester.

CISInformation class: allows to convey any Service Request and Service Feedback which are requested to be exchanged among Service Requester and Service Providers through the respective named classes ServiceRequest and ServiceFeedback.

ServiceRequest: conveys information related to a single Service Request

- Service Request creation and update time,
- predefinedService: to be chosen among an enumerated list such as processing, broadcast delivery, VMS message process, Traffic Management Plan activation,
- not predefined service name,
- custom service parameter: custom parameter to raise for processing,
- requestedAction: Approve, implement, terminate, cancel,
- element to process reference or external reference,
- expiry time when a service is valid only implemented within a limited time amount after which it will be no longer needed.

Service Request can be related to a Service Condition through the ServiceCondition class identifying the needs for that kind of service through some payload reference for a predefined, coded or not predefined, i.e. unpredictable condition.

ServiceRequest class also allows addressing the identification of involved Service Providers needed to implement such request and the corresponding service.

ServiceFeedback: allows to convey information about the processing of a Service request previously exchanged through reference information to the Service Request itself and specifying its Status among a set (compliant, failed, not compliant, processing, rejected, scheduled, success, timedOut) plus a reason for that status.

## C.3 Data dictionary overview

This data dictionary describes the characteristics of the different classes, attributes and roles appearing in the data model defined in C.2. The dictionary is specified as a set of tables grouping classes, attributes and roles for each package as they are defined in C.2.

For each package the following are successively provided:

- The class table,
- The association table,
- The attribute table.

Each table of a given type has the same structure.

The data dictionary is categorised into sections following the different UML model packages as mentioned above. It defines for every package the entities and elements corresponding.

The table columns have the following meaning:

- Column Name: they provide the symbolic name (either in Lower or Upper Camel Case) given to the corresponding class, attribute or association role.
- Column Designation: it provides the corresponding name in natural language of the corresponding class, attribute or role.
- Column Definition: it provides a comprehensive definition detailing this class, attribute or association role.

Some columns are specific for one or two tables. The class tables include the following two columns:

- Column Abstract: it indicates if the corresponding class is abstract (value “yes”) or concrete (value “no”). Abstract classes are defined in ISO/IEC 19505-1.

The attribute tables and the association tables include the following column:

- Column Multiplicity: it provides the number of occurrences a class may have when instantiating this association (resp. a class attribute may have when instantiating this class). The adopted syntax is the following: m..n where 'm' and 'n' respectively represent the minimum and the maximum value of multiplicity.

  For association roles, the possible value for 'm' are:

  - 0 in case of an optional participation of the corresponding class when instantiating the association;
  - 1 in case of a mandatory participation of the corresponding class when instantiating the association;
  - 2, 3, … in case a minimum number of participations of the corresponding class is explicitly defined when instantiating the association.

  For association ends, the possible value for 'n' are:

  - 1 in case only one class instance is at most participating at the association instantiation;
  - \* in case several instances are allowed participating at the association instantiation;
  - 2, 3, .. in case a maximum number of participations of the corresponding class is explicitly defined when instantiating the association.

  For attributes, the possible value for 'm' are:

  - 0 in case of an optional attribute;
  - 1 in case of a mandatory association / attribute;
  - 2, 3, … in case a minimum number of occurrences is explicitly defined.

  For attributes, the possible value for 'n' are:

  - 1 in case only one attribute instance is allowed;
  - \* in case several instances are allowed for this attribute without being specified;
  - 2, 3, .. in case a maximum number of occurrences is explicitly defined.

For the attribute tables, the following column has been added:

- Column Type: it provides the class name used as data type. It is only provided for elements corresponding to class attributes. When the type name ends with 'Enum' this means it corresponds to an enumeration of accepted values defined in C.6.

For the association table, the following column has been added:

- Column Target: it provides the class name appearing at the second end of the relationship, i.e. linked through the corresponding association.

### C.3.1 Data Dictionary for "Basic Exchange Data Model"

The following sections define the data dictionary used for Basic Exchange Data Model

#### C.3.1.1 "Classes" package

##### C.3.1.1.1 Location of "Classes" package

The location of "Classes" package is:

- MessageContainer/CISInformation/Classes

##### C.3.1.1.2 Classes of the "Classes" package

| Class name | Designation | Definition | Stereotype | Abstract |
| --- | --- | --- | --- | --- |
| CISInformation | C i s information | CIS information | D2Class | no |
| ServiceFeedback | Service feedback | Feedback about a specific Service Request from the Service Implementer to the Requester | D2Class | no |
| ServiceRequest | Service request | Service Request from the Service Implementer to the Requester | D2VersionedIdentifiable | no |
| ServiceRequestCondition | Service request condition | specifies the condition which is behind the need for the service request, e.g. a specific situation or situation record, travel times status, specific road data or external conditions | D2Class | no |

Table C.1 - Classes of the "Classes" package

##### C.3.1.1.3 Specializations of the "Classes" package

There are no defined specializations in the "Classes" package.

##### C.3.1.1.4 Associations of the "Classes" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| --- | --- | --- | --- | --- | --- |
| CISInformation | serviceFeedback | Service feedback | Service feedback for the associated CISInformation | 0..\* | CISInformation.ServiceFeedback |
|  | serviceRequest | Service request | Service request for the associated CISInformation | 0..\* | CISInformation.ServiceRequest |
| ServiceFeedback | serviceProvider | Service provider | it identifies the service provider agent of the service feedback | 1..1 | ExchangeInformation.Agent |
| ServiceRequest | serviceProvider | Service provider | It identifies the list of the service provider agents of the service request | 1..\* | ExchangeInformation.Agent |
|  | serviceRequestCondition | Service request condition | Service request condition for the associated ServiceRequest | 0..1 | CISInformation.ServiceRequestCondition |
|  | serviceRequester | Service requester | It identifies the service requester agent of the service request | 1..1 | ExchangeInformation.Agent |

Table C.2 - Associations of the "Classes" package

##### C.3.1.1.5 Attributes of the "Classes" package

| Class name | Attribute name | Designation | Definition | Multiplicity | Type |
| --- | --- | --- | --- | --- | --- |
| ServiceFeedback | serviceRequestFeedbackReason | Service request feedback reason | additional text to feedback about the Status of the Service Request | 0..1 | Common.MultilingualString |
|  | serviceRequestReference | Service request reference | Reference to the service request to which refers the Service Feedback | 1..1 | Common.VersionedReference |
|  | serviceRequestStatus | Service request status | specifies the Status of Service request referenced | 1..1 | CISInformation.ServiceActionStatusEnum |
| ServiceRequest | cisActivationStatus | Cis activation status | activation status for CIS | 0..1 | CISInformation.CisActivationStatusEnum |
|  | customServiceParameter | Custom service parameter | a string conveying information for custom parameter to Service | 0..1 | Common.String |
|  | elementToProcessReference | Element to process reference | Element reference to be process | 0..1 | Common.Reference |
|  | elementToProcessVersionedReference | Element to process versioned reference | Element versioned reference to be process | 0..1 | Common.VersionedReference |
|  | expiryTime | Expiry time | date time until which to implement the required action for Service | 0..1 | Common.VersionedReference |
|  | externalReference | External reference | Extranle reference to be process | 0..1 | Common.String |
|  | notPredefinedServiceName | Not predefined service name | Name of service not predefined | 0..1 | Common.String |
|  | predefinedService | Predefined service | Type of predefined service | 1..1 | CISInformation.PredefinedServiceEnum |
|  | requestedAction | Requested action | identifies the action requested for the specified Service | 1..1 | CISInformation.ServiceActionEnum |
|  | servicerRequestCreationTime | Servicer request creation time | Time of creation request | 1..1 | Common.DateTime |
|  | servicerRequestVersionTime | Servicer request version time | Time of version request time | 1..1 | Common.DateTime |
| ServiceRequestCondition | conditionDescription | Condition description | A multilingual description of the condition under which the Service Request is instantiated | 0..1 | Common.MultilingualString |
|  | externalIdCondition | External id condition | en external reference ID to the condition for the Service Request | 0..\* | Common.String |
|  | referencedCondition | Referenced condition | the list of condition information which are referenced by a Identifiebla in payload publications | 0..\* | Common.Reference |
|  | versionReferencedCondition | Version referenced condition | the list of condition information which are version referenced by a Identifiebla in payload publications | 0..\* | Common.VersionedReference |

Table C.3 - Attributes of the "Classes" package

#### C.3.1.2 "Classes" package

##### C.3.1.2.1 Location of "Classes" package

The location of "Classes" package is:

- MessageContainer/ExchangeInformation/Classes

##### C.3.1.2.2 Classes of the "Classes" package

| Class name | Designation | Definition | Stereotype | Abstract |
| --- | --- | --- | --- | --- |
| Agent | Agent | an actor in the exchange context | D2Class | no |
| DynamicInformation | Dynamic information | Dynamic Exchange Information | D2Class | no |
| ExchangeContext | Exchange context | Exchange Context e.g. which defines the specific Exchange Pattern and Functional Exchange Profile and other details about Supplier & client | D2Class | no |
| ExchangeInformation | Exchange information | Exchange Information | D2ModelRoot | no |
| ReturnInformation | Return information | the information provided as rerturn after a message had been delivered | D2Class | no |
| SessionInformation | Session information | Session Information | D2Class | no |
| Subscription | Subscription | a subscription among a supplier and its client or among service providers and service requester in the collaborative ITS services franework | D2Class | no |

Table C.4 - Classes of the "Classes" package

##### C.3.1.2.3 Specializations of the "Classes" package

There are no defined specializations in the "Classes" package.

##### C.3.1.2.4 Associations of the "Classes" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| --- | --- | --- | --- | --- | --- |
| Agent | internationalIdentifier | International identifier | International identifier for the associated Agent | 0..1 | Common.InternationalIdentifier |
| DynamicInformation | returnInformation | Return information | Return information for the associated DynamicInformation | 0..1 | ExchangeInformation.ReturnInformation |
|  | sessionInformation | Session information | Session information for the associated DynamicInformation | 0..1 | ExchangeInformation.SessionInformation |
| ExchangeContext | clientOrCisProvider | Client or cis provider | it defines the client or CIS provider information of the exchange context, depending on Exchange Pattern it may be instantiated for single or multiple client or no one | 0..\* | ExchangeInformation.Agent |
|  | subscription | Subscription | Subscription for the associated ExchangeContext | 0..1 | ExchangeInformation.Subscription |
|  | supplierOrCisRequester | Supplier or cis requester | it defines the supplier or CIS requester information of the exchange context | 1..1 | ExchangeInformation.Agent |
| ExchangeInformation | dynamicInformation | Dynamic information | Dynamic information for the associated ExchangeInformation | 1..1 | ExchangeInformation.DynamicInformation |
|  | exchangeContext | Exchange context | Exchange context for the associated ExchangeInformation | 1..1 | ExchangeInformation.ExchangeContext |
| Subscription | validity | Validity | Validity for the associated Subscription | 0..1 | Common.Validity |

Table C.5 - Associations of the "Classes" package

##### C.3.1.2.5 Attributes of the "Classes" package

| Class name | Attribute name | Designation | Definition | Multiplicity | Type |
| --- | --- | --- | --- | --- | --- |
| Agent | address | Address | the network address of the exchange agent | 0..1 | Common.String |
|  | name | Name | name of the agent in the exchange context | 0..1 | Common.String |
|  | referenceID | Reference i d | a reference for the agent in the exchange context | 0..1 | Common.String |
|  | serviceURL | Service u r l | the URL to address the agent service | 0..1 | Common.String |
| DynamicInformation | completedPaylod | Completed paylod | attribute which can be used to indicate when a payload had been completed or not within the current message, when set to false the following messages will deliver and complete all the payload content relative ot the current exchange or current session | 0..1 | Common.Boolean |
|  | confidentiality | Confidentiality | the level of confidentiality associated to the current exchanged information in the message | 0..1 | ExchangeInformation.ConfidentialityLevel |
|  | exchangeStatus | Exchange status | Status of Exchange defined by protocol Specification | 1..1 | ExchangeInformation.ExchangeStatusEnum |
|  | exchangeStatusDescription | Exchange status description | multilingual textual Status description of Exchange defined by protocol Specification | 0..1 | Common.MultilingualString |
|  | messageGenerationTimestamp | Message generation timestamp | the date time in which the message had been generated | 1..1 | Common.DateTime |
|  | messageSequencingNumber | Message sequencing number | a number, always increasing within a same session among a client and supplier, which can be used to order message within a delivery | 0..1 | Common.NonNegativeInteger |
| ExchangeContext | codedExchangeProtocol | Coded exchange protocol | the exchange protocol type as referenced by any standard or by agreement among client and supplier, e.g. Snapshot Pull, Simple Push, Collaborative ITS Services, etc | 1..1 | ExchangeInformation.ProtocolTypeEnum |
|  | exchangeSpecificationVersion | Exchange specification version | the version of the protocol used for the exchange as by standard or as agreed among client and supplier | 1..1 | Common.String |
|  | nonCodedExchangeProtocol | Non coded exchange protocol | when a protocol is used in the exchange which is not predefined coded protocol, this attribute defines protocol information among supplier and client | 0..1 | Common.String |
|  | operatingMode | Operating mode | feature which specifies when the information should be delivered | 0..1 | ExchangeInformation.OperatingModeEnum |
|  | overallConfidentiality | Overall confidentiality | the generic confidentiality level associated to the exchange contex | 0..1 | ExchangeInformation.ConfidentialityLevel |
|  | updateMethod | Update method | exchange feature used in the protocol which specifies the rules to generate the information payload exchanged | 0..1 | ExchangeInformation.UpdateMethodEnum |
| ExchangeInformation | messageType | Message type | the message type which is used in specific exchange pattern to define the use of exchanged message, e,g, payload delivery, open session, keep alive, cis service request and feedback etc. | 0..1 | ExchangeInformation.MessageTypeEnum |
| ReturnInformation | codedInvalidityReason | Coded invalidity reason | it specifies the invalid information which had been found in a message by the receiver | 0..\* | ExchangeInformation.InvalidityReasonEnum |
|  | returnStatus | Return status | the return status of a message previously delivered | 1..1 | ExchangeInformation.ExchangeReturnEnum |
|  | returnStatusReason | Return status reason | the reason for the setting of the return status | 0..1 | Common.MultilingualString |
| SessionInformation | sessionID | Session i d | the ID of Sessione established among Client and Supplier | 1..1 | Common.String |
|  | startSession | Start session | the start date and time of the session | 0..1 | Common.DateTime |
| Subscription | deliveyFrequency | Delivey frequency | the planned time payload delivery frequence as number in seconds, it includes "keep alive" messages delivey when not payload is to be delivered | 0..1 | Common.NonNegativeInteger |
|  | name | Name | the descriptive name of the subscription | 0..1 | Common.String |
|  | referenceID | Reference i d | a reference idenfitication for the subscription for the exchange | 0..1 | Common.Reference |
|  | subscriptionEnd | Subscription end | it defines the date and time when the subscription is to be considered ended | 0..1 | Common.DateTime |
|  | subscriptionStart | Subscription start | it defines the date and time when the subscription is to be consiidered active | 0..1 | Common.DateTime |

Table C.6 - Attributes of the "Classes" package

#### C.3.1.3 "Classes" package

##### C.3.1.3.1 Location of "Classes" package

The location of "Classes" package is:

- MessageContainer/InformationManagement/Classes

##### C.3.1.3.2 Classes of the "Classes" package

| Class name | Designation | Definition | Stereotype | Abstract |
| --- | --- | --- | --- | --- |
| ElementReference | Element reference | Element Reference | D2Class | no |
| InformationManagedResourceList | Information managed resource list | Managed Resource List | D2Class | no |
| InformationManagement | Information management | Information Managment | D2Class | no |

Table C.7 - Classes of the "Classes" package

##### C.3.1.3.3 Specializations of the "Classes" package

There are no defined specializations in the "Classes" package.

##### C.3.1.3.4 Associations of the "Classes" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| --- | --- | --- | --- | --- | --- |
| InformationManagedResourceList | elementReference | Element reference | Element reference for the associated InformationManagedResourceList | 1..\* | InformationManagement.ElementReference |
| InformationManagement | informationManagedResourceList | Information managed resource list | Information managed resource list for the associated InformationManagement | 0..1 | InformationManagement.InformationManagedResourceList |

Table C.8 - Associations of the "Classes" package

##### C.3.1.3.5 Attributes of the "Classes" package

| Class name | Attribute name | Designation | Definition | Multiplicity | Type |
| --- | --- | --- | --- | --- | --- |
| ElementReference | managementStatus | Management status | It identifies the status of the element referenced | 1..1 | InformationManagement.ManagementTypeEnum |
|  | reference | Reference | It identifies an alement reference | 0..1 | Common.Reference |
|  | versionedReference | Versioned reference | It identifies an element versioned reference | 0..1 | Common.VersionedReference |

Table C.9 - Attributes of the "Classes" package

#### C.3.1.4 "MessageContainer" package

##### C.3.1.4.1 Location of "MessageContainer" package

The location of "MessageContainer" package is:

- MessageContainer

##### C.3.1.4.2 Classes of the "MessageContainer" package

| Class name | Designation | Definition | Stereotype | Abstract |
| --- | --- | --- | --- | --- |
| MessageContainer | Message container | a Container class to manage further information classes as Payload, Information Management, CIS Information and Exchange Information | D2ModelRoot | no |

Table C.10 - Classes of the "MessageContainer" package

##### C.3.1.4.3 Specializations of the "MessageContainer" package

There are no defined specializations in the "MessageContainer" package.

##### C.3.1.4.4 Associations of the "MessageContainer" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| --- | --- | --- | --- | --- | --- |
| MessageContainer | cisInformation | Cis information | Cis information for the associated MessageContainer | 0..1 | CISInformation.CISInformation |
|  | exchangeInformation | Exchange information | Exchange information for the associated MessageContainer | 1..1 | ExchangeInformation.ExchangeInformation |
|  | informationManagement | Information management | Information management for the associated MessageContainer | 0..1 | InformationManagement.InformationManagement |
|  | payload | Payload | Payload for the associated MessageContainer | 0..\* | Common.PayloadPublication |

Table C.11 - Associations of the "MessageContainer" package

##### C.3.1.4.5 Attributes of the "MessageContainer" package

There are no defined attributes in the "MessageContainer" package.

### C.3.2 Data Dictionary of \<\<D2Datatype\>\> for "Basic Exchange Data Model"

There are no defined data types in the "Basic Exchange Data Model".

### C.3.3 Data Dictionary of \<\<D2Enumeration\>\> for "Basic Exchange Data Model"

#### C.3.3.1 Introduction

This clause contains the definitions of all enumerations which are used in the "Basic Exchange Data Model".

#### C.3.3.2 The \<\<D2Enumeration\>\> "CisActivationStatusEnum"

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| agreed | Agreed | the CIS activation proposal had been agreed by all involved service providers |
| agreementRequested | Agreement requested | the request to agree on a CIS had been delivered to all service providers |
| cancellationRequested | Cancellation requested | a request to cancel the activated CIS had been raised |
| cancelled | Cancelled | the CIS activation had been canceled |
| implementationRequested | Implementation requested | an implementation request had been delivered to all involved service providers |
| implemented | Implemented | the CIS had been implemented by all involved service providers |
| scheduled | Scheduled | Tthe CIS request had been scheduled to be implemented at specific date and time |
| terminated | Terminated | the CIS had been terminated by all involved service providers |
| terminationRequested | Termination requested | a request to terminate the CIS had been requested to all involved service providers |

Table C.12 - Values contained in the enumeration "CisActivationStatusEnum"

#### C.3.3.3 The \<\<D2Enumeration\>\> "ConfidentialityLevel"

enumeration to express the level of confidentiality i.e. the level of risk to to harm individual security, safety or privacy rights

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| high | High | high risk |
| low | Low | negligible risk |
| moderate | Moderate | moderate risk |
| normal | Normal | considerable risk |
| unrestricted | Unrestricted | no risk |
| veryRestricted | Very restricted | very high risk |

Table C.13 - Values contained in the enumeration "ConfidentialityLevel"

#### C.3.3.4 The \<\<D2Enumeration\>\> "ExchangeReturnEnum"

Enumeration that identifies the return status

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| ack | Ack | request fulfilled |
| closeSessionRequest | Close session request | client request to close session |
| fail | Fail | request failed |
| snapshotSynchronisationRequest | Snapshot synchronisation request | client request for snapshot synchronisation |

Table C.14 - Values contained in the enumeration "ExchangeReturnEnum"

#### C.3.3.5 The \<\<D2Enumeration\>\> "ExchangeStatusEnum"

Enumeration that identifies the status of exchange session

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| closingSession | Closing session | the closure of Session is under negotiation for protocol with Session management |
| offline | Offline | no exchange is possible due to lack of connectivity |
| online | Online | exchange connection is regular with no errors detected |
| openingSession | Opening session | Session Opening for protocols with Session management |
| resuming | Resuming | some errors had happened and Session is resuming for protocol with Session Management |
| undefined | Undefined | the exchange status is not defined in the exchange implementation |

Table C.15 - Values contained in the enumeration "ExchangeStatusEnum"

#### C.3.3.6 The \<\<D2Enumeration\>\> "InvalidityReasonEnum"

a list of possible invalidity reason for messages

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| invalidCISInformation | Invalid c i s information | CIS Information provided in the message is not valid due to some reason |
| invalidClient | Invalid client | the client in the exchange is not valid due to some reason |
| invalidExchangeContext | Invalid exchange context | exchange context information are not valid due to some reason |
| invalidInformationManagement | Invalid information management | exchange information management provided in message are not valid due to some reason |
| invalidMessage | Invalid message | the message is invalid due to some reason |
| invalidPayload | Invalid payload | the payload content provided in the message is not valid due to some reason |
| invalidSequencingNumber | Invalid sequencing number | the sequenceing number proided int the message is not valid due to some reason |
| invalidSession | Invalid session | the session ID provided in the message is not valid |
| invalidSupplier | Invalid supplier | the supplier specified in the exchange is not valid due to some reason |
| other | Other | the message is not valid due to other unspecified condition |

Table C.16 - Values contained in the enumeration "InvalidityReasonEnum"

#### C.3.3.7 The \<\<D2Enumeration\>\> "ManagementTypeEnum"

Enumeration of status information

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| cancelled | Cancelled | The information has been cancelled |
| closed | Closed | The information has been closed |

Table C.17 - Values contained in the enumeration "ManagementTypeEnum"

#### C.3.3.8 The \<\<D2Enumeration\>\> "MessageTypeEnum"

e list of message type which can be implemented to define specifice exchange pattern features

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| CISFeedback | C i s feedback | message conveying CIS feedback message |
| CISServiceRequest | C i s service request | message conveying CIS Service request |
| closeSession | Close session | message conveying close session request |
| keepAlive | Keep alive | message conveying keep alive message |
| openSession | Open session | message conveying open session request |
| payloadDelivery | Payload delivery | message conveying payload delivery |
| return | Return | message conveying return information |

Table C.18 - Values contained in the enumeration "MessageTypeEnum"

#### C.3.3.9 The \<\<D2Enumeration\>\> "OperatingModeEnum"

the enumeration of the possible operating mode which can be adopted in the exchange

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| conditionTriggered | Condition triggered | the information update is sent when a specific application level condition is found |
| onOccurrence | On occurrence | the delivey of information happens as soon as the information is updated on the supplier system |
| other | Other | other condition when supplier delivers information or client pull temporal condition |
| periodic | Periodic | the infomation is provided by the supplier or pulled for by the client on specific timing or cyclic timeout |

Table C.19 - Values contained in the enumeration "OperatingModeEnum"

#### C.3.3.10 The \<\<D2Enumeration\>\> "PredefinedServiceEnum"

list of predefined service requests

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| broadcastDelivery | Broadcast delivery | Service delivery broadcast |
| other | Other | other service |
| tmpActivation | Tmp activation | Service TMP activation |
| vmsMessageProcessing | VMS message processing | Activation of VMS Message processign on information |

Table C.20 - Values contained in the enumeration "PredefinedServiceEnum"

#### C.3.3.11 The \<\<D2Enumeration\>\> "ProtocolTypeEnum"

a list of protocol type as possible exchange specification available

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| deltaPull | Delta pull | in a pull delivery the information gathered is all updated information after last delivery |
| deltaPush | Delta push | in a push delivery all updated information after last delivery is provided as payload |
| other | Other | other protocol type |
| simpleCIS | Simple c i s | collaborative ITSService service request and feedback are implemented without link monitoring and session management |
| simplePush | Simple push | a snapshot or delta Push delivery context with link monitoring but without session management |
| snapshotPull | Snapshot pull | all activ information avaliable by the supplier is retrived by the client in a pull operation |
| snapshotPush | Snapshot push | all active information available is delivered by the supplier in a pull operation |
| statefulCIS | Stateful c i s | collaborative ITS Service Request and Feedback with session management and link monitoring |
| statefulPush | Stateful push | a Push delivery context with link monitoring but without session management |

Table C.21 - Values contained in the enumeration "ProtocolTypeEnum"

#### C.3.3.12 The \<\<D2Enumeration\>\> "ServiceActionEnum"

The current or requested status of TMP activation during request, implementation and termination phases

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| agreement | Agreement | request for CIS agreement |
| cancellation | Cancellation | request to cancel the CIS Agreement or Implementation Request before agreement or implementation phase is completed |
| implementation | Implementation | the request of CIS Implementation, whenever no need of agreement proposal is needed, or a previous proposal have been agreed |
| processing | Processing | request to process information according to Requested Service (e.g. processing of any information to generate messages to display on VMS) |
| scheduling | Scheduling | Request to schedul an activity to be activated at a specific time |
| statusInformation | Status information | Request on previously delivered service request processing status information, to be delivered in Feedback |
| termination | Termination | request to terminate the CIS Activation once implemented |

Table C.22 - Values contained in the enumeration "ServiceActionEnum"

#### C.3.3.13 The \<\<D2Enumeration\>\> "ServiceActionStatusEnum"

Defines values of service status

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| cancellationRequest | Cancellation request | request to cancel the CIS |
| compliant | Compliant | service request has been found compliant to required specification for the service |
| failed | Failed | service request failed during processing |
| notCompliant | Not compliant | service request has not been found compliant to required specification for the service |
| processing | Processing | service request processing fase is not yet completed |
| rejected | Rejected | service request has been rejected by the service provider |
| success | Success | the Service Request had been successfully processed by the Service Provider |
| terminationRequest | Termination request | request to terminate the CIS |
| timedOut | Timed out | the Service Request had not been fulfilled in the agreed time |
| updateRequest | Update request | request to update the CIS |

Table C.23 - Values contained in the enumeration "ServiceActionStatusEnum"

#### C.3.3.14 The \<\<D2Enumeration\>\> "UpdateMethodEnum"

the list of the possible operating method which are managed for exchange

| Enumerated value name | Designation | Definition |
| --- | --- | --- |
| allElementUpdate | All element update | for situation delivered the information of all situation elements is updated in a single delivery |
| allInformationUpdate | All information update | the payload delivers all elements which have some information updated since the last delivery, can be named "delta" update |
| other | Other | othe update method available implemented by the supplier |
| singleElementUpdate | Single element update | any single element update is delivered |
| snapshot | Snapshot | all active and/or available information is delivered |

Table C.24 - Values contained in the enumeration "UpdateMethodEnum"

### C.3.4 Data Dictionary of \<\<Datatype\>\> for "ExchangeDataModel"

#### C.3.4.1 Overview

There are no specific data types defined in the "ExchangeDataModel". However, different attributes are used and are on generic data types which are in principle defined in the content packages. They often map to intrinsic datatypes of PSM.

#### C.3.4.2 The data type "DateTime"

A combination of integer-valued year, month, day, hour, minute properties, a decimal-valued second property and a time zone property from which it is possible to determine the local time, the equivalent UTC time and the time zone offset from UTC.

#### C.3.4.3 The data type "MultilingualString"

A multilingual string, whereby the same text may be expressed in more than one language. If the data type is not implemented as such in the targeted PSM it may mapped to a String.

#### C.3.4.4 The data type "Reference"

A reference to an identifiable managed object where the identifier is unique. It comprises an identifier (e.g. GUID) and a string identifying the class of the referenced object.

#### C.3.4.5 The data type "String"

A character string whose value space is the set of finite-length sequences of characters. Every character has a corresponding Universal Character Set code point (as defined in ISO/IEC 10646), which is an integer.

#### C.3.4.6 The data type "VersionedReference"

A reference to an identifiable version managed object where the combination of the identifier and version is unique. It comprises an identifier (e.g. GUID), a version (NonNegativeInteger) and a string identifying the class of the referenced object.
