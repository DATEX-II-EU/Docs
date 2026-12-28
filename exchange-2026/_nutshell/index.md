# Exchange 2026 in a nutshell

Minimal version of the Exchange 2026 specification supporting DATEX II version content 3.x

## Purpose and scope

The DATEX II exchange specifications have grown such that the full DATEX II Exchange 2026 specification has over 250 pages. The present document is an attempt to convey the essential aspects for interoperability within 20 pages. This means that useful explanation and commentary from the full specification is omitted - the selection here aims to reduce the risk of misunderstanding but does not eliminate it, and the full specification is recommended for the patient reader.

This specification follows the model-driven approach of DATEX II - the specifications are first stated in platform-independent UML models, then following systematic mappings the technology-specific requirements are stated.

Exchange 2026 is a web services specification using WSDL and SOAP, with DATEX II 3.X content encoded in XML. The UML data models have corresponding XML Schema encodings following EN 16157-1. The UML behavioural models are mapped to WSDL where the UML operations become SOAP operations and the types of parameters and return values are mapped to corresponding XML Schema types. The alternative implementation of snapshot pull by plain HTTP is not described in this document.

The UML models in this document are a compliant reduction of ISO TS 19468, and the WSDL/SOAP/XML specifications are a compliant subset of ISO TS 14827-4.

This document follows the approach of the main Exchange 2026 specification in not including the WSDL and XML Schema inline in the text, but by reference to downloadable files from [Downloads - DATEX II Docs](<https://docs.datex2.eu/exchange-2020/downloads/>).

In Exchange 2026 security is specified separately from other exchange requirements and marked “Informative”; the building blocks can be selected without impact on the other Exchange 2026 requirements, and details are not covered in this document.

### Use case

This document specifies interfaces between a supplier that supplies DATEX II data and a client that receives that data. The full Exchange 2026 specification defines a basic “information delivery” scenario and a second scenario “collaborative ITS services” that supports more than just data exchange, but this “nutshell” specification covers only the information delivery scenario.

## Exchange features and patterns

The full Exchange 2026 specification defines a set of “features” which are groups of “requirements”, with explanations. This “nutshell” specification does not identify them - the interfaces are as they are defined here, and experienced system integrators will understand the from the interface specifications what kinds of features they do or do not support.

Exchange 2026 defines alternative 4 styles of interface, called “exchange patterns”. The 4 exchange patterns are:

**Snapshot pull** - the client initiates the exchange, and only the last snapshot version is provided.

**Snapshot push** - the server initiates the exchange, and only the last snapshot version is provided.

**Simple push** - an enrichment of snapshot push, with two alternative modes of delivery of data, and link monitoring.

**Stateful push** - a further enrichment adding session management operations.

## Content exchanged - the Exchange data model

The integration point between the exchange interface specifications and the DATEX II content models is the “Exchange data model”. The types of the data payloads in the UML and WSDL interfaces come from this Exchange data model. Those types wrap DATEX II data content (for example a SituationPublication instance) along with additional exchange metadata. The Exchange data model is itself a DATEX II model - a UML model following EN 16157-1:2018 with encodings generated in the same way as other DATEX II content - and for the XML-based Exchange 2026 specification the generated XML Schemas are used.

#### Platform-Independent Model

##### MessageContainer

The typical entry-point is the MessageContainer, which contains a collection of PayloadPublication objects (as defined in EN 16157-7:2018 and specific DATEX II v3.X content models) plus metadata for exchange, and optionally metadata for information management and for the Collaborative ITS Services scenario - the latter is not further defined in this specification.

##### ExchangeInformation

ExchangeInformation conveys information about the exchange:

Exchange context - information about the supplier and optionally the client, represented as Agent objects; confirmation of the type and version of the protocol; optional specification of the operating mode and update method used.

Dynamic information - exchange (service) status and timestamp, and optionally further status details, a sequence number if used for synchronization, session identity, and a flag indicating whether the payload is complete or there is more to come.

Return information (optional) - return status for a specific message

Subscription details (optional) - identity, period of validity, and delivery frequency.

message type (optional)

Although some of this information should be apparent from the specific context in which the exchange happens, it may be instantiated as data to simplify or enable some application-level checks.

Where DynamicInformation details imply further exchange features not defined in the sequence diagrams in this document, such as multi-part delivery and synchronization requests, these features are not mandatory, and if supported should be defined in specific service documentation.

##### InformationManagement

InformationManagement is used where data objects have a lifecycle and can become obsolete - for example for traffic situations that are cleared or planned traffic management actions that have been cancelled - at one time there will be data objects in the payload publication, and then when those objects become obsolete they may be omitted from the publication; extra confirmation of their removal may be contained in the InformationManagedResourceList, which has a collection of element references with a status (cancelled or closed).

A data dictionary for this model is included in the Annex.

### XML Schema

XML Schemas for the Exchange data model: [https://docs.datex2.eu/\_static/data/exchange/2020.1/exchangexsd.zip](<https://docs.datex2.eu/_static/data/exchange/2020.1/exchangexsd.zip>)

## Snapshot Pull

In this exchange pattern, the client shall initiate the exchange, and only the last snapshot version shall be provided by the supplier.

### Platform-independent model

The client invokes an operation pullSnapshotData() and the Supplier returns a MessageContainer.

In all exchanges of a snapshot, when a client receives a MessageContainer that no longer contains information that was present in a previous exchange, that information shall be understood to be closed or cancelled.

### WSDL

[docs.datex2.eu/\_static/data/exchange/2020/SnapshotPull.wsdl](<https://docs.datex2.eu/_static/data/exchange/2020/SnapshotPull.wsdl>)

## Snapshot Push

In this exchange pattern, the supplier shall initiate the exchange, and only the last snapshot version shall be provided. This may be on-occurrence or periodic, as the context requires.

### Platform-independent model

The Client shall support an operation putData() which the Supplier invokes, sending a MessageContainer. The Client returns an ExchangeInformation in response.

### WSDL

[docs.datex2.eu/\_static/data/exchange/2020/SnapshotPush.wsdl](<https://docs.datex2.eu/_static/data/exchange/2020/SnapshotPull.wsdl>)

## Simple Push

Despite the name, Simple Push is an enrichment of Snapshot Push, adding link monitoring, and having two alternative complementary modes of delivery of data.

### Platform-independent model

When using this exchange pattern, the Client and Supplier shall support a putData() operation, and optionally a putSnapshotData() operation. In each of these the Supplier sends a MessageContainer and the Client responds with an ExchangeInformation.

In putSnapshotData() the Supplier sends all currently available data as a snapshot of overall state, regardless of what that Client may have already received. If supported, this is done when the Supplier initialises exchange for that Client, and then periodically with an agreed period.

In putData() the Supplier sends available data that the Supplier considers has not yet been delivered to the Client. This is done when data becomes available to the Supplier.

A Client may use the ExchangeInformation return from any operation to request a resynchronisation, and if this feature is supported then the Supplier should then invoke putSnapshotData().

The Client and Supplier shall also support a keepAlive() operation.

When the Supplier invokes keepAlive() it sends an ExchangeInformation, and the Client returns an ExchangeInformation. The keepAlive operation should be invoked when no other data has been pushed for an agreed period. If a Client fails to respond to any Simple Push operation, the Supplier may assume that the Client is offline and is no longer required to invoke further operations for that Client.

### WSDL

[docs.datex2.eu/\_static/data/exchange/2020/SimplePush.wsdl](<https://docs.datex2.eu/_static/data/exchange/2020/SnapshotPull.wsdl>)

## Stateful Push

Stateful Push is a further enrichment of Simple Push, adding explicit session management operations.

### Platform-independent model

When an agreed exchange is to be realised, a Supplier shall invoke openSession() on the Client. Until this succeeds or is no longer required, the Supplier shall continue to attempt retries after time delays.

Once openSession() succeeds, the Supplier shall proceed with calls as defined in the Simple Push pattern, but with the following refinements:

- The DynamicInformation.sessionInformation property shall be populated with a sessionID in all operations.
- The putSnapshotData operation shall be supported.
- A full snapshot (putSnapshotData) is sent in the first session between this Supplier and Client, but in subsequent sessions the Supplier may (if defined in a specific agreement) send a partial update (putData) with only the data updated since the last successful exchange.

If any operation invoked by the Supplier on the Client fails to complete successfully, the Supplier should no longer invoke put or keepAlive operations; instead it should attempt to invoke closeSession() once and then revert to attempting to invoke openSession() until that succeeds.

### WSDL

[docs.datex2.eu/\_static/data/exchange/2020/StatefulPush.wsdl](<https://docs.datex2.eu/_static/data/exchange/2020/SnapshotPull.wsdl>)

## Security

Formally Exchange 2026 contains no security requirements, since its annexes on security are all marked Informative, but the intention is that when implementing a specific security building block, the defined requirements for that building block should be followed. Implementation is typically on a separate layer from the other Exchange 2026 requirements, for example in SOAP headers not governed by WSDL. Security building blocks should be selected after risk analysis.

## Annex A - Exchange data model - data dictionary

This annex defines the data dictionary for the Exchange data model, omitting the structures that are specific to the Collaborative ITS Services scenario.

### MessageContainer/ExchangeInformation/Classes package

#### Classes of the "Classes" package

| Class name | Designation | Definition | Stereotype | Abstract |
| :---: | :---: | :---: | :---: | :---: |
| Agent | Agent | an actor in the exchange context | D2Class | no |
| DynamicInformation | Dynamic information | Dynamic Exchange Information | D2Class | no |
| ExchangeContext | Exchange context | Exchange Context e.g. which defines the specific Exchange Pattern and Functional Exchange Profile and other details about Supplier & client | D2Class | no |
| ExchangeInformation | Exchange information | Exchange Information | D2ModelRoot | no |
| ReturnInformation | Return information | the information provided as rerturn after a message had been delivered | D2Class | no |
| SessionInformation | Session information | Session Information | D2Class | no |
| Subscription | Subscription | a subscription among a supplier and its client or among service providers and service requester in the collaborative ITS services franework | D2Class | no |

#### Specializations of the "Classes" package

There are no defined specializations in the "Classes" package.

#### Associations of the "Classes" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| :---: | :---: | :---: | :---: | :---: | :---: |
| Agent | internationalIdentifier | International identifier | International identifier for the associated Agent | 0..1 | Common.InternationalIdentifier |
| DynamicInformation | returnInformation | Return information | Return information for the associated DynamicInformation | 0..1 | ExchangeInformation.ReturnInformation |
|  | sessionInformation | Session information | Session information for the associated DynamicInformation | 0..1 | ExchangeInformation.SessionInformation |
| ExchangeContext | clientOrCisProvider | Client or cis provider | it defines the client or CIS provider information of the exchange context, depending on Exchange Pattern it may be instantiated for single or multiple client or no one | 0..\* | ExchangeInformation.Agent |
|  | subscription | Subscription | Subscription for the associated ExchangeContext | 0..1 | ExchangeInformation.Subscription |
|  | supplierOrCisRequester | Supplier or cis requester | it defines the supplier or CIS requester information of the exchange context | 1..1 | ExchangeInformation.Agent |
| ExchangeInformation | dynamicInformation | Dynamic information | Dynamic information for the associated ExchangeInformation | 1..1 | ExchangeInformation.DynamicInformation |
|  | exchangeContext | Exchange context | Exchange context for the associated ExchangeInformation | 1..1 | ExchangeInformation.ExchangeContext |
| Subscription | validity | Validity | Validity for the associated Subscription | 0..1 | Common.Validity |

#### Attributes of the "Classes" package

| Class name | Attribute name | Designation | Definition | Multiplicity | Type |
| :---: | :---: | :---: | :---: | :---: | :---: |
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

### MessageContainer/InformationManagement/Classes package

#### Classes of the "Classes" package

| Class name | Designation | Definition | Stereotype | Abstract |
| :---: | :---: | :---: | :---: | :---: |
| ElementReference | Element reference | Element Reference | D2Class | no |
| InformationManagedResourceList | Information managed resource list | Managed Resource List | D2Class | no |
| InformationManagement | Information management | Information Managment | D2Class | no |

#### Specializations of the "Classes" package

There are no defined specializations in the "Classes" package.

#### Associations of the "Classes" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| :---: | :---: | :---: | :---: | :---: | :---: |
| InformationManagedResourceList | elementReference | Element reference | Element reference for the associated InformationManagedResourceList | 1..\* | InformationManagement.ElementReference |
| InformationManagement | informationManagedResourceList | Information managed resource list | Information managed resource list for the associated InformationManagement | 0..1 | InformationManagement.InformationManagedResourceList |

#### Attributes of the "Classes" package

| Class name | Attribute name | Designation | Definition | Multiplicity | Type |
| :---: | :---: | :---: | :---: | :---: | :---: |
| ElementReference | managementStatus | Management status | It identifies the status of the element referenced | 1..1 | InformationManagement.ManagementTypeEnum |
|  | reference | Reference | It identifies an alement reference | 0..1 | Common.Reference |
|  | versionedReference | Versioned reference | It identifies an element versioned reference | 0..1 | Common.VersionedReference |

### MessageContainer package

#### Classes of the "MessageContainer" package

| Class name | Designation | Definition | Stereotype | Abstract |
| :---: | :---: | :---: | :---: | :---: |
| MessageContainer | Message container | a Container class to manage further information classes as Payload, Information Management, CIS Information and Exchange Information | D2ModelRoot | no |

#### Specializations of the "MessageContainer" package

There are no defined specializations in the "MessageContainer" package.

#### Associations of the "MessageContainer" package

| Class name | Association end | Designation | Definition | Multiplicity | Target |
| :---: | :---: | :---: | :---: | :---: | :---: |
| MessageContainer | cisInformation | Cis information | Cis information for the associated MessageContainer | 0..1 | CISInformation.CISInformation |
|  | exchangeInformation | Exchange information | Exchange information for the associated MessageContainer | 1..1 | ExchangeInformation.ExchangeInformation |
|  | informationManagement | Information management | Information management for the associated MessageContainer | 0..1 | InformationManagement.InformationManagement |
|  | payload | Payload | Payload for the associated MessageContainer | 0..\* | Common.PayloadPublication |

#### Attributes of the "MessageContainer" package

There are no defined attributes in the "MessageContainer" package.

### Data Dictionary of «D2Enumeration» for "Basic Exchange Data Model"

#### The «D2Enumeration» "ConfidentialityLevel"

*differences with UML under investigation!*

Enumeration to express the level of confidentiality i.e. the level of risk to to harm individual security, safety or privacy rights

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| High | High | high risk |
| Low | Low | negligible risk |
| Moderate | Moderate | moderate risk |
| Normal | Normal | considerable risk |
| Unrestricted | Unrestricted | no risk |
| veryRestricted | Very restricted | very high risk |

#### The «D2Enumeration» "ExchangeReturnEnum"

Enumeration that identifies the return status

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| ack | Ack | request fulfilled |
| closeSessionRequest | Close session request | client request to close session |
| fail | Fail | request failed |
| snapshotSynchronisationRequest | Snapshot synchronisation request | client request for snapshot synchronisation |

#### The «D2Enumeration» "ExchangeStatusEnum"

Enumeration that identifies the status of exchange session

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| closingSession | Closing session | the closure of Session is under negotiation for protocol with Session management |
| offline | Offline | no exchange is possible due to lack of connectivity |
| online | Online | exchange connection is regular with no errors detected |
| openingSession | Opening session | Session Opening for protocols with Session management |
| resuming | Resuming | some errors had happened and Session is resuming for protocol with Session Management |
| undefined | Undefined | the exchange status is not defined in the exchange implementation |

#### The «D2Enumeration» "InvalidityReasonEnum"

a list of possible invalidity reason for messages

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| invalidCISInformation | Invalid c i s information | CIS Information provided in the message is not valid due to some reason |
| invalidClient | Invalid client | the client in the exchange is not valid due to some reason |
| invalidExchangeContext | Invalid exchange context | exchange context information are not valid due to some reason |
| invalidInformationManagement | Invalid information management | exchange information management provided in message are not valid due to some reason |
| invalidMessage | Invalid message | the message is invalid due to some reason |
| invalidPayload | Invalid payload | the payload content provided in the message is not valid due to some reason |
| invalidSequencingNumber | Invalid sequencing number | the sequenceing number proided int the message is not valid due to some reason |
| invalidSession | Invalid session | the session ID provided in the message is not valid |
| invalidSupplier | Invalid supplier | the supplier specified in the exchange is not valid due to some reason |
| Other | Other | the message is not valid due to other unspecified condition |

#### The «D2Enumeration» "ManagementTypeEnum"

Enumeration of status information

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| cancelled | Cancelled | The information has been cancelled |
| closed | Closed | The information has been closed |

#### The «D2Enumeration» "MessageTypeEnum"

The list of message type which can be implemented to define specifice exchange pattern features

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| CISFeedback | C i s feedback | message conveying CIS feedback message |
| CISServiceRequest | C i s service request | message conveying CIS Service request |
| closeSession | Close session | message conveying close session request |
| keepAlive | Keep alive | message conveying keep alive message |
| openSession | Open session | message conveying open session request |
| payloadDelivery | Payload delivery | message conveying payload delivery |
| return | Return | message conveying return information |

#### The «D2Enumeration» "OperatingModeEnum"

The enumeration of the possible operating mode which can be adopted in the exchange

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| conditionTriggered | Condition triggered | the information update is sent when a specific application level condition is found |
| onOccurrence | On occurrence | the delivey of information happens as soon as the information is updated on the supplier system |
| other | Other | other condition when supplier delivers information or client pull temporal condition |
| periodic | Periodic | the infomation is provided by the supplier or pulled for by the client on specific timing or cyclic timeout |

#### The «D2Enumeration» "ProtocolTypeEnum"

a list of protocol type as possible exchange specification available

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| deltaPull | Delta pull | in a pull delivery the information gathered is all updated information after last delivery |
| deltaPush | Delta push | in a push delivery all updated information after last delivery is provided as payload |
| other | Other | other protocol type |
| simpleCIS | Simple c i s | collaborative ITSService service request and feedback are implemented without link monitoring and session management |
| simplePush | Simple push | a snapshot or delta Push delivery context with link monitoring but without session management |
| snapshotPull | Snapshot pull | all activ information avaliable by the supplier is retrived by the client in a pull operation |
| snapshotPush | Snapshot push | all active information available is delivered by the supplier in a pull operation |
| statefulCIS | Stateful c i s | collaborative ITS Service Request and Feedback with session management and link monitoring |
| statefulPush | Stateful push | a Push delivery context with link monitoring but without session management |

#### The «D2Enumeration» "UpdateMethodEnum"

the list of the possible operating method which are managed for exchange

| Enumerated value name | Designation | Definition |
| :---: | :---: | :---: |
| allElementUpdate | All element update | for situation delivered the information of all situation elements is updated in a single delivery |
| allInformationUpdate | All information update | the payload delivers all elements which have some information updated since the last delivery, can be named "delta" update |
| other | Other | othe update method available implemented by the supplier |
| singleElementUpdate | Single element update | any single element update is delivered |
| snapshot | Snapshot | all active and/or available information is delivered |
