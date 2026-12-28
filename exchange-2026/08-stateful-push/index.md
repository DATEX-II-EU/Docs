# Stateful Push

## Overview

The "Stateful Push" exchange pattern / FEP at PIM level is based on information messages sent or pushed by a supplier to a client. This exchange pattern can be implemented in several platforms: some examples are pushing generated XML content by http/post, or client providing a SOAP Web service method "push" by which data can be provided to a client by a supplier.

This "Stateful Push" adds extra features to the "Snapshot Push" exchange pattern in order to manage "Session life cycle" and "Link monitoring", as well as synchronisation/realignment in case of communication breaks or system maintenance. Further for "Data Delivery" features it enables, besides "snapshot" payload delivery, any update of information e.g. allowing single element updates. These mechanisms will be fully explained at the PIM level in the following subclauses.

To describe the exchange pattern/FEP at PIM level all the features are described in a general abstract format, independently from the specific technologic platform in which this model will be implemented (e.g. http/get XML or Web services).

| **Features area** | **Feature** | **Stateful Push available** |
| --- | --- | --- |
| Subscription contract | Contract | N |
|  | Catalogue | N |
| Session | Session life cycle | Y |
|  | Link monitoring | Y |
| Information management | Operating modes | Periodic / On Occurrence based on supplier triggering conditions |
|  | Update methods | Snapshot, Single Element Update,<br>All Element Update |
|  | Life cycle management | Y |
| Data delivery | Data delivery | Y |
|  | Data request | Snapshot realignment |
|  | Large datasets handling | Y, optional |
|  | Synchronisation | Y |
| Self-description | Handshake | N |
| Communication | Compression | At PSM level |
|  | Communication | At PSM level |
| Security | Security | At PSM level after IBBs selection |

Table 12 – Selection of features for Stateful Push

## Exchange pattern messages definition

### Overall presentation

Information delivery business scenario description and definition state that data exchange is needed to align the information kept by the supplier system into the client system; for this purpose, an exchange system is used which provides tools enabling messages generation and their transfer between a supplier and a client (Figure 26).

[![Stateful Push exchange actors](<https://docs.datex2.eu/exchange-2026/images/image030.png>)](<https://docs.datex2.eu/exchange-2026/images/image030.png>)

Figure 26 – Stateful Push exchange actors

The "Stateful Push" exchange pattern is described in the following subclauses.

### Basic exchange pattern

In a stateful push context, the client provides a mechanism to receive data from an action taken at the supplier site invoking specific resources / methods offered by the client.

Therefore, the supplier logically "pushes" messages to the client. The client shall acknowledge what is received by a return exchange information to the supplier. This exchange information return message is available to bring information back from the client to the supplier, such as SessionId, failure, success, snapshot synchronisation request. Return message information is logically described in this PIM, while implementation will be defined at PSM level.

As in "Simple Push", the "Stateful Push" client provides two mechanism to the "Stateful Push" supplier to push data:

- a "push" method is intended to push "available data" which had not yet been delivered to the client, based on some supplier side logic and status,
- a "snapshot push" is intended to push "all currently available data", also called "snapshot" of information, i.e. current information at supplier system or last retrieved information for sampled data (see Annex F). This "snapshot push" method is used for synchronisation purposes among client and supplier.

Besides "push" data delivery methods the simple push client also provides a "keep alive" method to implement link monitoring capabilities among client and supplier, the keep alive method is used from the supplier to advise the client when no information updates are to be delivered, so the supplier delivers a "keep alive" message to check and enable the client to check that exchange systems and network connection are available, despite the supplier doesn't need to exchange payload content. "Keep Alive" messages are delivered by the supplier to the client, according a time interval which is defined among them.

"Stateful Push" session management methods are available to implement session management features; such methods, namely openSession and closeSession usage which are used to define dynamic exchange information context to enable session management exchange features.

In the context of this "Stateful Push" FEP+EP framework, to enable interoperability among client and supplier, all rules defined in this clause apply.

Any stateful push client exchange system SHALL realise a stateful push client interface wich provides a putSnapshotData, a putData, an openSession, a closeSession mehod and a keepalive method.

Any stateful push supplier exchange system SHALL realise a stateful push supplier interface which can invoke the putSnapshotData, putData, openSession, closeSession and keepAlive methods provided by the stateful push Client interface to deliver data or snapshot data and information to implement link monitoring and session management.

Figure 27 shows the communication diagram for simple push FEP + EP.

In this FEP+EP framework the supplier "pushes" messages to the client.

The client shall acknowledge the received message by a return information to the supplier. This return information shall be coded as ExchangeInformation.

> [!NOTE]
>
> This return message is available to bring some exchange information from the client to the supplier which may be used for any further exchange features implementations or application level checks or processing which are out of scope of this document.

[![Stateful Push exchange subsystems, interface interactions and methods](<https://docs.datex2.eu/exchange-2026/images/image031.png>)](<https://docs.datex2.eu/exchange-2026/images/image031.png>)

Figure 27 – Stateful Push exchange subsystems, interface interactions and methods

The supplier takes the initiative to push the data, or the snapshot data, under the following conditions:

- **On occurrence push**: as soon as an information is updated at the supplier systems, this condition triggers the exchange supplier to manage an alignment to the exchange client to update the client system as soon as possible after this update.
- **Periodic push**: at predefined time interval the supplier starts an exchange based on client and supplier agreement (subscription contract).
- A **snapshot synchronisation** with the whole currently available content snapshot at exchange initialitation, e.g. the first time data are exchanged among supplier and client.

  - **First session initialisation:** a global snapshot alignment is needed to convey all currently valid data at the first connection of exchange.
  - **Session initialisation**: after a session had been created the client shall be aligned with an incremental delta synchronisation when a partial update feature is enabled, delivering all updated content since last exchange, or with a global synchronisation with all the current active content in case the snapshot alignment feature is enabled (this may also depend on specific payload depending on the agreement between client and supplier or contract).
- **Response to a snapshot synchronisation request**: one snapshot alignment may also be transmitted to the client for internal system needs/maintenance/debug, it can be requested by the client via any return messages, i.e. as a specific return value in returned exchange information**.**

### Relevant exchange information from exchange data model

Basic exchange data model has been provided to allow an implementation that delivers more payload contents in the same message and further information to allows managing extra features which are not required by the basic Snapshot Push exchange.

In order to ensure interoperability, the exchange data model wrapping shall be used in this exchange pattern.

A container shall be pushed to client using basic exchange data model as stated in the previous figure.

An ExchangeInformation object shall be returned from **putData** to convey information about exchange operation and connection status.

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

#### Payload information

- Generation timestamp information

  - Requirement: timely, reliable Information, session management.

### List of exchanged messages

Different messages or supplier/client interactions are exchanged in the Stateful Push which are needed to manage session, synchronisation, payload exchange, link monitoring. These are formally contained in messages pushed to a client by a supplier or in messages returned from client to supplier.

| Interaction<br>Message | Direction<br>Supplier<br>Client | Designation | Description | Exchanged<br>information | Optional |
| --- | --- | --- | --- | --- | --- |
| Open Session | Direct | openSession | The supplier initialise a push delivery session. | Exchange<br>Information | N |
| Payload Push | Direct | putData | Push delivery of payload, which has not been yet delivered from supplier to client.<br>It shall contain in Exchange information the Session ID, previously obtained with OpenSession, referring which session it is pushing data. | Payload +<br>Exchange<br>Information<br>(MessageContainer) | N |
| Snapshot Payload Push | Direct | putSnapshotdata | Push delivery of current available payload, i.e. snapshot after a first initialised session in caso of first connection or after an explicit snapshot realignment request from the client. It shall contain in exchange information the Session ID, previously obtained with OpenSession, referring which session it is pushing data. | Snapshot<br>Payload +<br>Exchange<br>Information<br>(MessageContainer) | N |
| Keep Alive | Direct | keepAlive | Test exchange link and confirm session validity when no payload push update is needed.<br>It shall deliver the Session ID of a previously opened session, wrapped in Exchange Information. | Exchange<br>Information | N |
| Close Session | Direct | closeSession | Message to gracefully close a delivery session, initiated by the supplier | Exchange<br>Information | N |
| Exchange Information Return | Return | D2Exchange Infomation | Exchange information is returned from client to supplier to provide return status i.e. Success, Fail, Snapshot Synchronisation Request and to easy controls such as supplier and client identification. | Exchange<br>Information | N |

Table 13 – List of message types and detailed content

## State Diagrams

The supplier initiates the communication and can be aware of the client status based on the client return response to the supplier.

The following diagram (Figure 28) describes the client status as monitored and managed by the supplier.

[![Supplier-side Stateful Push state diagram](<https://docs.datex2.eu/exchange-2026/images/image032.png>)](<https://docs.datex2.eu/exchange-2026/images/image032.png>)

Figure 28 – Supplier-side Stateful Push state diagram

The following diagram (Figure 29) describes the supplier status as monitored and managed by the client.

[![Client-side Stateful Push state diagram](<https://docs.datex2.eu/exchange-2026/images/image033.png>)](<https://docs.datex2.eu/exchange-2026/images/image033.png>)

Figure 29 – Client-side Stateful Push state diagram

Specific management in the initialisation and termination of a push process should be considered at the application level in the supplier and client systems.

## Features implementation description

### Overview

This subclause provides a description and the corresponding specification for each feature identified in the context diagram, according to the Publish-Subscribe data exchange architecture. The following features are specified:

- Subscription contract;
- Subscription (also known as session);
- Information management;
- Data delivery;
- Communication/protocol.

The corresponding classes, attributes and relationships described in the class diagrams included in the next subclauses are described in C.4.

### Subscription contract

#### Contract

Managed offline, not automated. It assumes information for controlling to be implemented in a client to assess the identity of supplier and authenticate the supplier request in messages exchange.

#### Catalogue

Managed offline, not automated.

### Session

#### Session life cycle

After the session status management diagrams, the following sequence diagram illustrates the exchanged message and the expected return and behaviour.

When a session needs to be initiated, an "Open Session" is tried in loop until it succeeds.

A failure when opening a session includes cases of a client who has not subscribed or is not authorised. Checking this can be ensured at the PSM level (e.g. this could include VPN setting or IP firewall or signatures handling), logical information may be included in exchange data to be managed in subscription check at the client side.

When a session is "ON" the supplier pushes available payload data to the client in case one of the 2 conditions is fulfilled:

- payload available for On Occurrence operating mode, or
- payload delivery time-out for Periodic push operating mode.

In case no payload is available a" Keep Alive" message is used to check session status for the supplier and the client.

When no "Keep Alive" message or no payload is received, after a "Keep Alive" time-out the client invalidates the session on its side and returnsa "Close Session" message to prevent any attempt of push from the supplier.

If any push or keep alive fails the supplier invalidates the session and starts a new loop to open session.

Realignment messages are managed when a session is opened, a global synchronisation request from the client is returned in opening session when needed. Further any global synchronisation may be asked by a client in any push return as well but this does not close the session.

Any message and return in the sequence diagram (Figure 30) will be mapped in PSM definition to real platform available implementation such as a web service "Service request and return" or any other available mechanism in a specific platform.

[![Stateful Push sequence diagram for session life cycle and data delivery](<https://docs.datex2.eu/exchange-2026/images/image034.png>)](<https://docs.datex2.eu/exchange-2026/images/image034.png>)

Figure 30 – Stateful Push sequence diagram for session life cycle and data delivery

#### Link monitoring

"Keep Alive" is based as described in the previous session life cycle.

When data is available a payload push is exchanged which informs the client and the supplier about the session and systems status: The push is received from the supplier on the client side and the return of Push on payload push on the supplier side guarantees the network is available and the systems are up and running.

When no data is available and a time-out has expired a "Keep Alive" message is exchanged to check the network and system availability.

In case a payload push or a "Keep Alive" fails the session shall be invalidated (the retry mechanism is to describe at the PSM level introducing a logical push mapping iterated for a maximum number of attempts).

### Information management

#### Operating modes

The available operating modes for supplier Push are either periodic, or condition-triggered (based on the supplier-side conditions and the interchange agreement at the subscription).

The general description of the operating modes is done at the PIM level, no extra details are needed in this subclause for PIM/exchange pattern / FEP.

A payload Push is triggered based on the agreed operating mode defined at the subscription between the client and the supplier.

#### Update methods

Available updated methods are: Snapshot, Single element update, All elements update.

All updates available are conveyed in a payload publication push message.

The general description of the update methods is done at the PIM level, no extra details are needed in this subclause for PIM/exchange pattern / FEP.

#### Life cycle management

The description of life cycle management is done at the PIM level.

The life cycle management for exchanging data among a client and a supplier is embedded in the operating mode and the update method which have been chosen in the subscription contract.

The push delivery method allows conveying information from a supplier to a client as two different sets of information.

Sampled data can be conveyed (pushed) as "Periodic" or "On occurrence" of a global payload containing all currently active data or last collected data.

A "Single element" or "All elements" update push can be done for any operating mode, i.e. with "On occurrence" or "Periodic" push.

### Data delivery

#### Data delivery

Session life cycle online section allows sending data when available at the supplier system by triggering a data ready condition.

A periodic push condition is also possible based on contract agreement among supplier and client.

See sequence diagram at the session life cycle for messaging details.

#### Data request

Not fully implemented in this pattern.

A snapshot synchronisation request can be managed in the client return data, by the return status described in the "Basix Exchange Data Model" by returnStatus set as snapshotSynchronisationRequest.

This feature implementation is not mandatory in this FEP, agreement to manage among client and supplier are needed to enable full interoperability.

#### Large datasets handling

Not fully implemented in this pattern.

A multi-part data delivery can be optionally implemented by supplier by setting in the delivered message within exchange "Dynamic Information" setting the completedPayload as false, as described in Basic Exchante Data Model, it will inform the client one or more subsequent message will be delivered to complete the payload information, until the attribute completedPayload will be set as true.

This feature implementation is not mandatory in this FEP, agreement to manage among client and supplier are needed to enable full interoperability.

#### Synchronisation

Global synchronisation and delta synchronisation are available in Stateful Push.

The global synchronisation is managed at the first session with a client or under a client request.

The delta synchronisation is managed once a session had been created and closed due to a network error or any other condition, so that not-delivered payload data is stored at the supplier side and delivered to the client as soon as a session is established again.

### Self-description

The handshake is not available.

### Communication

The communication features are implemented at the PSM level; they are relevant to a specific platform chosen on which the exchange pattern will be implemented (e.g. http/XML, Web services with SOAP, REST, etc.).

### Security

Security features are to be specified after specific IBBs are chosen besides the functional behaviour and are fully described at PSM level.

### General optimisation issues

Some exchange pattern features of any context diagrams features groups (e.g. information management, data delivery etc.) allow the implementation of general optimisation such as processing saving and bandwith.

Payload timestamp information is available for client-side processing optimisation made at the application level.

Snapshot Push messages may be generated for all clients reducing processing resources at the supplier-side.

No extra optimisation issues are considered in this EP+FEP.

## "Stateful Push" SOAP webservices PSM definition

In the "Stateful Push" SOAP webservices exchange interface:

- The SOAP WSDL client method to implement openSession shall be the wsdl method named "openSession" " which shall accept as input an "ExchangeInformation" XML message data structure and shall return an "ExchangeInformation" XML message data structure.
- The SOAP WSDL client method to implement closeSession shall be the wsdl method named "closeSession" " which shall accept as input an "ExchangeInformation" XML message data structure and shall return an "ExchangeInformation" XML message data structure.
- the SOAP WSDL client method to implement putSnapshotData shall be the wsdl method named "putSnapshotData" which shall accept as input a "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.
- the SOAP WSDL client method to implement putData shall be the wsdl method named "putData" which shall accept as input a "MessageContainer" XML message data structure and shall return an "ExchangeInformation" XML message data structure.
- the SOAP WSDL client method to implement keepAlive shall be the wsdl method named "keepAlive" which shall accept as input an "ExchangeInformation" XML message data structure and shall return an "ExchangeInformation" XML message data structure.

Messages are implemented by SOAP protocol adding SOAP envelope information. The corresponding WSDL file is given in [ANNEX I.5](<https://docs.datex2.eu/exchange-2026/annex/annex-i-wsdl-definition/index.md#i5-stateful-push-soap-wsdl-definition>).

Specific xsd definition profiled for the Stateful Push FEP+EP are available here.

> [!NOTE]
>
> Full model xsd definitions for Basic Exchange Data Model MessageContainer are available in [Annex J](<https://docs.datex2.eu/exchange-2026/annex/annex-j-xml-schemas-for-exchange-related-content/index.md>), FEP+EP profiled xsd are strongly suggested to reduce data redundancy and enable clearer data exchange to implement.
