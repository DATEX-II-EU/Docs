# Simple Push

## Overview

The "Simple Push" exchange pattern / FEP at PIM level is based on information messages sent or pushed by the supplier to a client. It can be implemented in several platforms: some examples are push of generated XML content by http/post, or client providing a SOAP WebService method "push" by which data can be provided by the supplier to the client.

This "Simple Push" adds extra features to the basic Snapshot Push exchange pattern to manage link monitoring, as well as synchronisation/realignment in case of communication lacks or system maintenance. This mechanism will be detailed at PIM level in the following subclauses.

To describe the exchange pattern/FEP at PIM level all features are described in a general abstract format, independently from the specific technology platform in which this model will be implemented. (e.g. http/get XML, WebService).

| Features Area | Feature | Simple Push available |
| --- | --- | --- |
| Subscription contract | Contract | N |
|  | Catalogue | N |
| Session | Session life cycle | N |
|  | Link monitoring | Y |
| Information management | Operating modes | Periodic / On Occurrence based on triggering of supplier condition |
|  | Update methods | Snapshot, Single Element Update, All<br>Element Update |
|  | Life cycle management | Y |
| Data delivery | Data delivery | Y |
|  | Data request | N |
|  | Large datasets handling | Y, optional |
|  | Synchronisation | Y, optional |
| Self-Description | Handshake | N |
| Communication | Compression | At PSM level |
|  | Communication | At PSM level |
| Security | Security | At PSM level after IBBs selecions |

Table 10 - Selection of features for Simple Push

## Exchange pattern messages definition

### Overall presentation

Information delivery business scenario description and definition state that data exchange is needed to align the information kept by the supplier system into the client system; for this purpose, an exchange system is used which provides tools enabling messages generation and their transfer between a supplier and a client (Figure 21).

[![Simple Push exchange actors](<https://docs.datex2.eu/exchange-2026/images/image025.png>)](<https://docs.datex2.eu/exchange-2026/images/image025.png>)

Figure 21 - Simple Push exchange actors

The "Simple Push" exchange pattern is described in the following subclauses.

### Basic exchange pattern

In a simple push context, the client provides a mechanism to receive data from action taken at a supplier site, invoking specific resources / methods offered by the client.

Therefore, the supplier logically "pushes" messages to the client. The client shall acknowledge what is received by a return exchange information to the supplier. This exchange information return message is available to bring information back from the client to the supplier, such as SessionId, failure, success, snapshot synchronisation request. Return message information is logically described in this PIM, while implementation will be defined at PSM level.

The simple push client provides two mechanism to the simple push supplier to push data:

- a "push" method is intended to push "available data" which had not yet been delivered to the client, based on some supplier side logic and status,
- a "snapshot push" is intended to push "all currently available data", also called "snapshot" of information, i.e. current information at supplier system or last retrieved information for sampled data (see [Annex F](<https://docs.datex2.eu/exchange-2026/annex/annex-f-data-delivery-background-stateless-and-stateful-information-with-information-life-cycle-management/index.md>)). this snapshot push method is used for synchronisation purposes among client and supplier.

Besides these push data delivery methods the simple push client also provides a "keep alive" method to implement link monitoring capabilities among client and supplier, the keep alive method is used from the supplier to advise the client when no information updates are to be delivered, so the supplier delivers a "keep alive" message to check and enable the client to check that echange systems and network connection are available, despite the supplier doesn't need to exchange payload content. "Keep Alive messaged are delivered by the supplier to the client, according a time interval which is defined among them.

In the context of this "Simple Push" FEP +EP framework, to enable interoperability among client and supplier, all rules defined in this clause apply.

Any simple push client exchange system SHALL realise a simple push client interface wich provides a putSnapshotData, a putData and a keepalive method.

Any simple push supplier exchange system SHALL realise a simple push supplier interface which can invoke the putSnapshotData, putData, keepAlive methods provided by the simple push Client interface to deliver data or snapshot data and information to implement link monitoring.

Figure 22 shows the communication diagram for simple push FEP + EP.

In this FEP+EP framework the supplier "pushes" messages to the client.

The client shall acknowledge the received message by a return information to the supplier. This return information shall be coded as ExchangeInformation.

> [!NOTE]
>
> This return message is available to bring some exchange information from the client to the supplier which may be used for any further exchange features implementations or application level checks or processing which are out of scope of this document.

[![Simple Push exchange subsystems, interface interactions and methods](<https://docs.datex2.eu/exchange-2026/images/image026.png>)](<https://docs.datex2.eu/exchange-2026/images/image026.png>)

Figure 22 - Simple Push exchange subsystems, interface interactions and methods

The supplier takes the initiative to push the data under the following conditions:

- **On Occurrence push**: as soon as information is updated at the supplier systems, this condition triggers the supplier to send push data to the client for updating the client system as soon as possible after this update.
- **Periodic push**: at a predefined time interval the supplier starts an exchange based on client and supplier agreement (subscription contract).
- A **snapshot synchronisation** with the whole currently available content snapshot at exchange initialitation, e.g. the first time data are exchanged among supplier and client.
- **Response to a snapshot synchronisation request**: one snapshot alignment may also be transmitted to the client for internal system needs/maintenance/debug, it can be requested by the client via any return messages, i.e. as a specific return value in returned exchange information**.**

### Relevant exchange information from exchange data model

#### Overview

Basic exchange data model has been provided to allow the implementation to deliver more payload contents on the same message and further information to allow managing extra features not required by the Simple Push exchange.

For interoperability convenience the exchange data model wrapping shall be managed in this exchange.

A payload shall be pushed to a client using basic exchange data model as reported in the previous figure.

An ExchangeInformation shall be returned from **putData** to convey information about exchange operation and connection status.

#### Exchange information

Information related to Exchange that should be managed to make application development easier are fully described in basic exchange data model.

Exchange Context information related are:

- Supplier related Information

  - Requirement: Supplier identification.
- Client related Information

  - Requirement: Client identification.

Dynamic Information information related are:

- Exchange DynamicInformation (provided both by the client and the supplier) wraps information such as exchangeStatus ("Success", "Fail", "Close Session Request", "Snapshot Synchronisation Request"), and SessionID

  - Requirement: Session management, Link monitoring.
- Message Generation timestamp information

  - Requirement: timely, reliable Information, session management.

### List of exchanged messages

Different messages or supplier / client interactions (invoked method) are exchanged in Simple Push which are needed to manage synchronisation, payload exchange, link monitoring. These are formally contained in messages pushed to a client by a supplier or in messages returned from client to supplier.

| **Interaction<br>message** | **Direction<br>supplier client** | **Designation** | **Description** | **Exchanged<br>information** | **Optional** |
| --- | --- | --- | --- | --- | --- |
| Payload Push | Direct | putData | Push delivery of payload, which has to be delivered from supplier to client.<br>Exchange information such as client and supplier identification and exchange status may be provided to easy controls. | Payload +<br>Exchange<br>Information<br>(MessageContainer) | N |
| Snapshot Payload Push | Direct | putSnapshotData | Push delivery of current available payload, i.e. snapshot after a first initialised session in case of first connection or after an explicit snapshot realignment request from the client. Exchange information such as client and supplier identification and exchange status may be provided to easy controls. | Snapshot Payload +<br>Exchange<br>Information<br>(MessageContainer) | Y |
| Keep Alive | Direct | keepAlive | Test exchange link and confirm session validity when no payload push update is needed, exchange information such as client and supplier identification and exchange status may be provided to easy controls and supplier identification. | Exchange<br>Information | N |
| Exchange Information Return | Return | Exchange<br>Information | Exchange information is returned from client to supplier to provide return status i.e. Success, Fail, Snapshot Synchronisation Request and to easy controls such as supplier and client identification. | Exchange<br>Information | N |

Table 11 - List of messages types and detailed content

## State Diagrams

The supplier initiates the communication and is made aware of the client status based on the client return response to the supplier.

The following diagram (Figure 23) describes the client status as monitored and managed by the supplier.

[![Supplier-side Simple Push state diagram](<https://docs.datex2.eu/exchange-2026/images/image027.png>)](<https://docs.datex2.eu/exchange-2026/images/image027.png>)

Figure 23 - Supplier-side Simple Push state diagram

The following diagram (Figure 24) describes the supplier status as monitored and managed by the client.

[![Client-side Simple Push state diagram](<https://docs.datex2.eu/exchange-2026/images/image028.png>)](<https://docs.datex2.eu/exchange-2026/images/image028.png>)

Figure 24 - Client-side Simple Push state diagram

Special management in initialisation and termination of Push process is to consider at the application level in supplier and client systems.

## Features implementation description

### Overview

This subclause provides a description and the corresponding specification for each feature identified in the context diagram, according to the Simple Push data exchange architecture. The following features are specified:

- Subscription contract;
- Subscription (also known as session);
- Information management;
- Data delivery;
- Communication/protocol.

### Subscription contract

#### Contract

Managed offline, not automated. It assumes information for controls to be implemented in client to assess the identity of supplier and authenticate the supplier request in messages exchange.

#### Catalogue

Managed offline, not automated.

### Session

#### Session life cycle

No session is managed for the current EP+FEP.

#### Link monitoring

Link monitoring is done by Payload Push and KeepAlive. When data is available a payload Push is exchanged which also informs client and supplier about the session and systems status: Push received from supplier on client side and return of push on payload push on supplier side guarantee the network is available and the systems are up and running.

When no data is available at supplier and a time-out has expired a KeepAlive message is exchanged to check network and system availability.

In case payload push or KeepAlive fails or times out, the supplier assumes the client is offline and keeps trace of its status for any management purposes at the supplier system side (for delivery retry mechanism is to be described at PSM level defining a logical push mapping iterated for a maximum number of times) (Figure 25).

[![Simple Push sequence diagram for link monitoring and data delivery](<https://docs.datex2.eu/exchange-2026/images/image029.png>)](<https://docs.datex2.eu/exchange-2026/images/image029.png>)

Figure 25 - Simple Push sequence diagram for link monitoring and data delivery

### Information management

#### Operating modes

Available operating mode for Simple Push is "Periodic", or "On Occurrence" (i.e. condition is triggered based on supplier) push based on supplier-side conditions.

Description of operating modes is done at a general PIM level; no extra details are needed in this subclause for PIM/Exchange Pattern / FEP.

A Payload Push condition is triggered based on the agreed operating mode defined at subscription among client and supplier.

#### Update methods

Available updated methods are: Snapshot, Single Element Update, All element update.

All updates available are conveyed in a payload publication push message.

Description of update methods is done at PIM level; no extra details are needed in this subclause for PIM/exchange pattern / FEP.

#### Life cycle management

Description of life cycle management is done at PIM level.

Life cycle management to exchange data between client and supplier is embedded with the operating mode and update method chosen at subscription contract.

Push delivery method allows conveying information from supplier to client as two different pieces of information.

Sampled data may be conveyed as Periodic or On Occurrence push of a snapshot payload containing all current active data or last collected data.

A Single/All Element updated push can be done for any operating mode as well with On Occurrence or Periodic Push.

### Data delivery

#### Data delivery

Based on sequence diagram described in Figure 25, the supplier after initialisation starts sending push information to a client: in case of stateful information delivery and based on the possibly agreed conditions of the subscription contract, e.g. it manages a snapshot push whenever it has no historical information about client status, deriving it is the first connection ever and a Snapshot Push is needed to align the client system when it is not the first time the supplier sends to the client normal payload push data, but the client for internal system needs can also require for snapshot push data by its return status.

After initialisation ready data condition at the supplier system side triggers a payload push delivery.

A periodic push condition is also possible based on contract agreement between supplier and client.

See sequence diagram at link monitoring life cycle for all messaging details.

#### Data request

Not fully implemented in this pattern.

A snapshot synchronisation request can be managed in the client return data, by the return status described in the "Basix Exchange Data Model" by returnStatus set as snapshotSynchronisationRequest.

This feature implementation is not mandatory in this FEP, agreement to manage among client and supplier are needed to enable full interoperability.

#### Large datasets handling

Not fully implemented in this pattern.

A multi-part data delivery can be optionally implemented by supplier by setting in the delivered message within exchange "Dynamic Information" setting the completedPayload as false, as described in Basic Exchante Data Model, it will inform the client one or more subsequent message will be delivered to complete the payload information, until the attribute completedPayload will be set as true.

This feature implementation is not mandatory in this FEP, agreement to manage among client and supplier are needed to enable full interoperability.

#### Synchronisation

Snapshot synchronisation and delta synchronisation are available in Simple Push.

Snapshot synchronisation is optionally managed at first connection with a client or under client request. In all other cases a Simple Push is delivered based on supplier site data available and conditions.

### Self-Description

Handshake not available.

### Communication

Communication features are implemented at PSM level, they are relevant to the specific Platform chosen on which the Exchange pattern will be implemented (e.g. http/XML, Web Services SOAP, REST).

### Security

Security requirement need to be specified after specific IBB are chose besides the functional behaviour and are fully described at PSM level.

### General optimisation issues

Some exchange pattern features of any context diagrams features groups (e.g. information management, data delivery etc.) allow the implementation of general optimisation such as processing saving and bandwith.

Payload timestamp information is available for client-side processing optimisation made at the application level.

Snapshot Push messages may be generated for all clients reducing processing resources at the supplier-side.

No extra optimisation issues are considered in this EP+FEP.

## "Simple Push" SOAP webservices PSM definition

The "Simple Push" SOAP web services implementation is defined according to the "Simple Push" FEP + EP PIM description which is described at **"Simple Push" Section of Exchange 2020 PIM,** where "Simple Push" exchange system functional characteristics and features are fully described.

In the "Simple Push" SOAP webservices exchange interface:

- the SOAP WSDL client method to implement putSnapshotData shall be the wsdl method named "putSnapshotData" which shall accept as input a "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.
- the SOAP WSDL client method to implement putData shall be the wsdl method named "putData" which shall accept as input a "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.
- the SOAP WSDL client method to implement keepAlive shall be the wsdl method named "keepAlive" which shall accept as input an "ExchangeInformation" XML message data structure and shall return an "ExchangeInformation" XML message data structure.

Messages are implemented by SOAP protocol adding SOAP envelope information. The corresponding WSDL file is given in [ANNEX I.4](<https://docs.datex2.eu/exchange-2026/annex/annex-i-wsdl-definition/index.md#i4-simple-push-soap-wsdl-definition>).

Specific xsd definition profiled for the Simple Push FEP+EP are available here.

> [!NOTE]
>
> Full model xsd definitions for Basic Exchange Data Model MessageContainer are available in [Annex J](<https://docs.datex2.eu/exchange-2026/annex/annex-j-xml-schemas-for-exchange-related-content/index.md>) , FEP+EP profiled xsd are strongly suggested to reduce data redundancy and enable clearer data exchange to implement.
