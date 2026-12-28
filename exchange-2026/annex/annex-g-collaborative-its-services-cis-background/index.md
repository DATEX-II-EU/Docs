# Annex G (informative) Collaborative ITS services (CIS) background

## G.1 Service-oriented vs. information delivery-oriented information exchange

The aim of traffic real-time information exchange among Traffic Information and Traffic Control Centres are:

- to inform the Traffic Control Centre operators of the situation that is being taken in the near area in order to help evaluate and prevent impact that may affect its competence;
- to request for information processing and delivery of services based on such exchanged information by the client centre, in order to support operational decisions and consequent implementation of operations and/or to inform drivers about safety and security behaviour for drivers who are approaching a specific reported situation location;

  - Via broadcast and personalized information channels (Radio, Bulletins, Call Centres, RDS-TMC Channel, web, etc.);
  - Via Variable Message Signs (VMS).

The first case is the plain information delivery business case, in which the only scope is data delivery itself and any further processing objective consideration is out of scope. Data are delivered with only request to be received and in most of implementations they are only syntactically checked.

This communication model applies when a centre can ignore for its objectives the final usage and processing outcomes which are derived from the information which is exchanged. This communication pattern has been fully addressed and described in data delivery communication pattern for data exchange specification.

Considering the whole process chain to transfer information gathered from a system to another system, the data delivery section is contained in the chain from the information supplier to the receiver node of a data exchange system.

[![Boundaries at data exchange system in centres - Information delivery business scenario](<https://docs.datex2.eu/exchange-2026/images/image049.png>)](<https://docs.datex2.eu/exchange-2026/images/image049.png>)

Figure G.1 - Boundaries at data exchange system in centres - Information delivery business scenario

The only objective of data delivery is to monitor that the delivered information has been received by the client correctly.

Introducing MMI as Man-Machine Interface, i.e. the TCC management systems used by the operator, the information chain among all the systems may be described as follows in Figure G.2.

[![Boundaries of data exchange systems in centres - Information delivery business scenario](<https://docs.datex2.eu/exchange-2026/images/image050.png>)](<https://docs.datex2.eu/exchange-2026/images/image050.png>)

Figure G.2 - Boundaries of data exchange systems in centres - Information delivery business scenario

Considering this framework, as specified in the latter case mentioned before, one can consider that information is not exchanged with the simple aim of delivering it to other centres for their internal usage, but with the scope it will be used at the centre to implement processing and further services to be consumed by other applications and systems.

To activate a processing based on these data information needs to be checked and not only syntactical but also semantic errors are relevant for the processing. Furthermore, checking and processing results, i.e. feedback, are fundamental.

In some use cases distributed processing and services have to be activated as a consequence of the validity of a certain piece of information such as traffic status or high impact condition occurring on the road (e.g. traffic element, road or weather or environmental condition). Management of such conditions by the centres may imply the need of one or more operations to be executed (i.e. services) by several Traffic Control Centres or Service Providers, for instance based on predefined Traffic Management Plan which had been elaborated for such conditions. This can happen also in case of extraordinary needs due to unpredictable events occurring in the road network which can affect road operations (such as major events and activities).

In this case a more complex workflow is implemented by the several nodes involved. The outcomes of proposal acknowledging and operation implementing are needed to all involved nodes to have evidence of the ongoing operations.

[![Example of Collaborative ITS Services business scenario](<https://docs.datex2.eu/exchange-2026/images/image051.png>)](<https://docs.datex2.eu/exchange-2026/images/image051.png>)

Figure G.3 - Example of Collaborative ITS Services business scenario

"**Collaborative ITS Services**" (**CIS**) explore user requirements and common techniques to address the needs and implement collaborative services by centres and they are based on exchanging information to be processed by other nodes and receiving the processing outcomes (feedback), giving a base to build more sophisticated workflows enabling to coordinate distributed operations among multiple centres.

A "**Collaboration Workflow"** may be seen as a composition of one or more sequences of

- Service request (based on exchanged payload),
- Processing results (Feedback),

among a pair or more of interoperating nodes.

These "Request and Feedback" building block sequences enable to set up a workflow, where application level rules can be added in a very structured configuration management

[![Example of Collaborative ITS Services workflow](<https://docs.datex2.eu/exchange-2026/images/image052.png>)](<https://docs.datex2.eu/exchange-2026/images/image052.png>)

Figure G.4 - Example of Collaborative ITS Services workflow

In this vision the data exchange system acts as an operational tool enabling to take shared decisions and implement and monitor shared actions by the CIS pattern which is described in the following clauses.

## G.2 CIS and TMP design

For Traffic Management Plan (TMP) definitions as well as design and operating concepts it is referred to the TMS Deployment Guideline (ref. [http://dg.its-platform.eu/DGs2012](<http://dg.its-platform.eu/DGs2012>) )

TMP may be seen in a more general vision as a road network configuration implemented by means of resources because of a scenario which conditions the road network status. The management of a TMP aims to improve the worsened status of the network (Level of Service - LOS) and achieve better global and/or local specific performances, which are based in term of traffic flow enhancement, safety and security performance and pollution reduction.

Figure G.5 describes operating TMP during time having Incidents or Road Conditions which impact on road network level of service, seen as a global indicator. Operating TMP management improves LOS and achieve better performances.

[![Network status (LOS) during incidents and conditions with TMP operating on road network](<https://docs.datex2.eu/exchange-2026/images/image053.png>)](<https://docs.datex2.eu/exchange-2026/images/image053.png>)

| Key |  |
| --- | --- |
| I | incident |
| T1 | TMP 1 |
| T2 | TMP 2 |
| C | condition |
| E | end of TMP |

Figure G.5 - Network status (LOS) during incidents and conditions with TMP operating on road network

When extending TMP approach description, any option for resource usage across the road network can be seen, such as commanding a Variable Message Sign or controlling a whole section of a Lane Control System as well as traffic signals in urban areas, as a service offered by a road operator or TCC operator to improve the road network performance as specified above.

Based on experience about road conditions and occurring situation frequency, traffic engineers may design solutions to cope with problems that frequently arise in road operation. A CIS design can be depicted as generalizing the TMP design expressed in EasyWay TMS DG, as shown in Figure G.6.

It starts with the description of the business scenario, i.e. the road incidents or conditions which impact the road network to be managed, then by defining the problem to which it is related and which has to be solved by the resources owned or managed by several organisations. After a feasibility study and subsequent discussion traffic engineers define a CIS (TMP) design to tackle the problem, with the resource configuration options to be used. Sometimes more than one configuration is possible to achieve the same result and this general result is named as strategy. All the possible measures to realise a strategy are inventoried. That CIS design then defines a CIS Activation Contract which states all the details and rules to exchange and make decision to operate CIS (TMP).

[![CIS (TMP) analysis, design, implementation and operation phases](<https://docs.datex2.eu/exchange-2026/images/image054.png>)](<https://docs.datex2.eu/exchange-2026/images/image054.png>)

Figure G.6 - CIS (TMP) analysis, design, implementation and operation phases

At real-time, a service request for CIS implementation will be exchanged, as well as feedbacks, to set up the predefined configuration of needed resources, i.e. strategy activation and single actions referred as well as the resource disposal by an organisation.

Extending TMP by the CIS concept any resource configuration (VMS, LCS, CCTV, traffic signals, etc) can be meant as a specific request for service to be activated by another centre.

Strategies and relative actions are concepts defined in Deployment Guidelines, triggering conditions mean the road situation or data which requires the need for operating a TMP or in a more general way CIS.

During operation, requests for services are usually to be validated by the involved centre operators, so a standard operation to implement CIS is based on 2 phases: CIS agreement and CIS execution; each of them is implemented by a specific service request and the execution is achieved after agreement has been done. In case the agreement is not achieved for a known reason, which can and should be fed back, the requester should evaluate how to deal with and possibly ask for a different alternative CIS (as shown in Figure G.6) or should evaluate the condition at a higher decisional level.

[![Two-phase CIS operation](<https://docs.datex2.eu/exchange-2026/images/image055.png>)](<https://docs.datex2.eu/exchange-2026/images/image055.png>)

Figure G.7 - Two-phase CIS operation

In a simpler service request, such as VMS management for only information purposes, the CIS request may still be valid, even if it will be implemented only by some of the centres involved, and it will itself be operating the same way if another centre does not execute such a request. In this case the agreement phase can be avoided and one phase execution CIS can be implemented: one of these cases is VMS setting for traffic condition information, i.e. when there is no need for coordinated management but only for information needs, any VMS setting implemented will improve the global service to road users, and no other management is needed in case, for instance, a VMS cannot represent this information due to a fault or because higher priority information is displayed on the requested VMS.

[![CIS implementation workflow with a requester centre and implementer centres](<https://docs.datex2.eu/exchange-2026/images/image056.png>)](<https://docs.datex2.eu/exchange-2026/images/image056.png>)

Figure G.8 - CIS implementation workflow with a requester centre and implementer centres

This can be seen in application of this workflow management for Traffic Management Plan.

[![TMP implementation phase description](<https://docs.datex2.eu/exchange-2026/images/image057.png>)](<https://docs.datex2.eu/exchange-2026/images/image057.png>)

Figure G.9 - TMP implementation phase description

[![Single TMP measure implementation via agreement and implementation phases](<https://docs.datex2.eu/exchange-2026/images/image058.png>)](<https://docs.datex2.eu/exchange-2026/images/image058.png>)

Figure G.10 - Single TMP measure implementation via agreement and implementation phases

## G.3 CIS implementation patterns

As seen in the previous paragraphs Collaborative ITS Services in this presentation is the availability, usage and shared management of ITS services implemented by centres distributed along the road network.

Figure G.11 depicts a set of connected centres, each of which exposes several services.

These services can be combined to implement CIS (through TMP) after the request of a specific requester centre (in red).

[![CIS as shared distributed services availability and usage among centres](<https://docs.datex2.eu/exchange-2026/images/image059.png>)](<https://docs.datex2.eu/exchange-2026/images/image059.png>)

Figure G.11 - CIS as shared distributed services availability and usage among centres

In real life each service is realised by its own customised interface, using each one proprietary parameters, datatypes, syntactical rules and semantic definitions. Each TCC ITS system implements many services that could even be accessed remotely to enable other centres to use them after agreement, for real-time services. Using these proprietary legacy interfaces, and even when implemented via standard interfaces as web services adjustment and agreement are needed among centres to set appropriate parameters for defining parameters values and semantics.

In the domain of Centre-to-Centre exchange, data exchange technology is used to standardise data and give shared syntactical check rules and semantic understanding, as well as common handshaking and behaviour for data exchange patterns and communication errors or network failures management.

In this framework CIS data exchange can be seen as the usage of exchange nodes as a data exchange interface to convey information to enable and control services, adapting the legacy protocols of individual clients and server legacy systems, and wrapping individual node services, i.e. nodes acting as gateways which wrap the heterogeneity of several languages, and national legacy systems enabling interoperability and common strategies achievement.

[![CIS by data exchange: nodes act as gateways wrapping individual centre complexity and adapting semantics to a standardised language and interface](<https://docs.datex2.eu/exchange-2026/images/image060.png>)](<https://docs.datex2.eu/exchange-2026/images/image060.png>)

Figure G.12 - CIS by data exchange: nodes act as gateways wrapping individual centre complexity and adapting semantics to a standardised language and interface

A service interface may be realised exposing a "common general" Collaborative ITS Service interface through which a service may be invoked by the node of the actual TCC server (ITS system) and payload(s) can be conveyed which will be processed by the invoked service.

[![CIS by data exchange: implementation through "web services" call](<https://docs.datex2.eu/exchange-2026/images/image061.png>)](<https://docs.datex2.eu/exchange-2026/images/image061.png>)

Figure G.13 - CIS by data exchange: implementation through "web services" call

First option for a service method interface:

```
CISService «Interface»(Payload Feedback) CIService(ServinceName, ServiceData(Payload), Reference)
```

That could be used with conventional shared names services like "TMPlanService" or "Feedback".

```
CISService «Interface» (Payload Feedback) CIService( «TMPlanService», ServiceData(TMPlanPayload))

CISService «Interface» (Payload Feedback) CIService( «Feedback», ServiceData(Payload Feedback))
```

A further optional use for requesting CIService consists in passing the requested service name as data in the request payload and for feedback CISFeedback.

```
CISService «Interface» (Payload Feedback) CISFeedback( ServiceData(Feedback), Scenario(TMPlanPayload))
```

Obviously requesting for a service via the exchange node is not directly invoking the service on that ITS system but abstracting the operation of invoking service and demanding it through the exchange node, having information or data parameters required for the service, adapted by the exchange node client gateway to the specific service parameters of the specific ITS system.

Thus invoking a service through exchange can also be equivalent as conveying one or more exchange payloads and invoking specific services through their "ServiceName" and this means in this case information delivery pattern conveying information and data through exchange nodes. This implies that information delivery of service request publication could be used to actually request for services so the same interface and WS notification can fully be used to convey payloads among exchange nodes for new service requests and service scenario exchanged payloads.

Examples:

- Requesting one or more centres to implement VMS message sending situation record and asking it to be processed to address VMS messages based on predefined rules.
- Requesting one or more centres to implement on some specific VMS specific messages explicitly conveyed through VMS publication.
- Requesting one or more centres to implement a specific predefined TMP, sending a TMP publication (or more generally CIS through CIS service request publication).

In the other direction, there is also the need for the node requesting the service to be informed about the success or failure of the service request, i.e. a feedback, which also is information that can be exchanged using exchange nodes wrapped in a feedback publication.

Again, the feedback can be seen as a return information from a CIS invocation or simply as a payload itself exchanged back from the node executing the service.

As seen in G.1 showing the sequence diagrams and all actors to be considered when a service is to be implemented on exchange data, to have the overall feedback of the service request implies the whole process to implement the Service needs to be completed before receiving such feedback. In this case service invocation can only be synchronous, and some IT resources allocated by the service request will be locked while waiting for such process to be completed, and further agreement phase normally implies human operator to take some manual actions and decisions.

During the service implementing phase some intermediate processing results could be notified to the requester, before the overall result is achieved, giving evidence of progressive processing phase. It is better to quickly feed the request back about only syntactical check and send other intermediate and final feedbacks based on the progressive evolution in the processing phases.

The situation can be expressed by the following Figure G.14:

[![Intermediate and overall processing feedback in a multiphase implementation service](<https://docs.datex2.eu/exchange-2026/images/image062.png>)](<https://docs.datex2.eu/exchange-2026/images/image062.png>)

Figure G.14 - Intermediate and overall processing feedback in a multiphase implementation service

## G.4 Competition policies

A further question to consider prior to thinking about any implementation/PSM solution for managing Collaborative ITS Services, is competition policies which run and regulate the business cases.

Whenever a service is designed as a resource usage to some objective which is active and shared or notified by a service requester to a service implementer, it is necessary to think about this kind of resource and how it can be managed if some other requests get concomitantly with the current one which is first known.

Whenever there is a need to allocate the same resource to different usages and use cases consider competition policies to observe are to consider. There are two main policies:

### First Come - First Served (FIFO) policy

Request for services may be considered as they come, and there is an implicit lock of resources for booking, the resource is granted to the first request received.

An example of such is about car or lorry parks booking in a specific parking area, like secure parking areas for HGV. It implies guaranties for the booked resource and the payment of a fee to book, lost or partially refunded if the resource is not used. There may also be policies to release resources after a timeout period in case they are not used and the resource release is allowed with a partial or total refund within a certain amount of time.

In Figure G.15 the use case is depicted in which a request can be granted by a booking and payment service provider which manages communication to parking service providers implementing the locking and releasing of resources after payment guarantees.

[![CIS schema for booking parking resources](<https://docs.datex2.eu/exchange-2026/images/image063.png>)](<https://docs.datex2.eu/exchange-2026/images/image063.png>)

Figure G.15 - CIS schema for booking parking resources

### Conditional priority

Either when considering services as VMS displaying information messages about road situations or Traffic Management Plans the rule to manage priority is different as a new situation may arise that is much more relevant to be displayed on VMS, or to be managed by TCC with a different network operation set leading to a completely different scenario and TMP management.

This conditional priority policy is considered when several service requests are received subsequently and a more recent one may have higher urgency, so that the first request is rejected or its cancellation/termination requested after a first approval and the higher-ranked TMP request due to a more impacting situation needs to be served.

Depending on the competition policy

### First Come First Served

Distributed transactions protocols are needed to ensure consistency and avoid conflicts. The field of application is related to payment and booking of resources which will be allocated and could be released under precise conditions, such as:

1. Parking facilities;
2. Tunnel slot booking;
3. Alternative path allocation per vehicle, for dynamic rerouting;
4. Special path prescription / Specific itinerary for HGV or abnormal indivisible goods.

### Conditional priority

Several decision levels can be implied, as well as an operator decision based on rules or Decision Aiding System may be needed to evaluate priority and solve conflicts. In some cases, conflicts are managed at a higher decisional level. As a requirement need for exchange there is a need to manage workflows enabling decision making and resuming.
