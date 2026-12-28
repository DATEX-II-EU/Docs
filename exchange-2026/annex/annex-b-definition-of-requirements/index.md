# Annex B (normative) Definition of requirements

## B.1 Information requirements

The primary intent of the information delivery scenario is the provision of information by a supplier to a client. This subclause provides requirements that are related to the data actually being transferred from supplier to client. For each requirement it is stated whether applicable to data delivery or Collaborative ITS Services (CIS) business scenarios, assuming for CIS supplier is intended as service requester and client as service provider and data are exchanged or processed as input to provision of services.

| Requirement | Description | Data<br>delivery | Collaborative ITS services |
| --- | --- | --- | --- |
| Simple server | In a simple exchange the supplier keeps no track of previous interactions that have occurred between with any of its clients. Therefore, the client is responsible for providing the supplier with all information it can need in order to serve his request. Note that this requirement does not oblige the supplier to have a mechanism for receiving state information as that depends on the availability of other requirements described in this clause (e.g. filter handling). | Y |  |
| Stateful server | Any supplier implementing this feature should provide some sort of state keeping mechanism that will allow it to know what information was sent to his client. Therefore, it would be possible for the supplier to send only information that has not been already sent before. A supplier implementing this mechanism can also support other requirements that allow clients to shape<br>the actual data set being received (e.g. filter handling). | Y | Y |
| Subscription | The information that a supplier delivers to a client is defined by a subscription. A subscription results from an interchange/license agreement, where both parties agree on parameters like, e.g. the information type and periodicity that should be observed upon data delivered. The supplier can choose to reject requests without proper subscription, or it can deliver a standard set of information. | Y | Y |
| Catalogue exchange | The information a supplier provides is described in a catalogue. The catalogue is used to identify the<br>information contained in a subscription. | Y | Y |
| Self-description | The ability of two nodes to exchange information that will allow them to negotiate the requirements<br>supported by both of them (handshake).<br>This feature deals with exchange parameters, which is different from a catalogue exchange that deals with content. | Y | Y |
| Filter handling | A supplier implementing this feature enables clients to provide specific filters that shall be applied to the<br>information being exchanged. | Y | Y |
| Client profiles | A client profile lets suppliers shape the information they send according to the requirements of the client requesting it. | Y | Y |
| Interchange/License agreement | Legal artefact where parties taking part in data exchange define the terms and conditions that govern the whole exchange process (e.g. Non-disclosure of<br>information, service level agreements, etc.). | Y | Y |
| Integrity | This feature implies that the data that is prepared by the supplier should reach its intended recipient without being tampered in any way, semantic, structural or other. | Y | Y |
| Full audit trail data delivery (all state changes) | All data item versions are delivered to the client. | Y | Y |
| Snapshot data delivery (last known state) | Only the current version of the data items is delivered to the client. | Y | Y |
| Incremental Data Delivery | A mechanism where the server sends only the information that has changed since the previous exchange cycle | Y | Y |
| Reference datasets for different versions | Service a supplier should provide for the client to access referenced data in a versioned way. Even if new versions appear the old versions remain accessible. | Y | Y |
| Extensibility | Extensions to the data exchange protocol should be supported; therefore, any implementation of the data delivery use case shall take into account that the protocol can evolve. Thus, each message should state the protocol version it refers to. | Y | Y |
| Support for life cycle management | A set of function for updating information at client systems according to updated information gathered at supplier system | Y | Y |
| Support for information processing | A set of functions that will let the supplier (as service requester) tell the client (as service provider) what to do with the information being exchanged (processing directive). |  | Y |
| Support for feedback on information processing | A set of functions that will let the client (service provider) tell the supplier (service requester) the outcomes of processing the information by the stated directive which had been exchanged. |  | Y |
| Distributed transaction | A capability for the exchange system to coordinate among several involved service provider systems to collaborate in implementing a distributed service. |  | Y |
| Distributed atomic transaction | A capability for the exchange system to coordinate among several involved service provider systems to collaborate in implementing a distributed service keeping consistency in transaction. |  | Y |
| Synchronization | A mechanism that lets clients request the whole set of information currently known to the supplier to ensure that its internal data structures be in exactly the same state as those of the supplier. (intended for CIS the Service provider needs the exact information to provide the requested services) | Y | Y |
| Delayed delivery | In the case that preparing and sending a data set by the supplier would take too much time to complete, the supplier should inform the client about this fact. This mechanism should also define how and when the client would be able to access the information it needs. | Y |  |
| Data delivered as soon as possible | This feature is used to ensure that the supplier sends the information as soon as it becomes available in its system. | Y | Y |
| On demand request (query) | The ability of the client to ask the server for information it needs whenever it wants (Client pull). | Y |  |

Table B.1 — Information requirements

## B.2 Communication requirements

Communication requirements characterise the mechanism that data exchange nodes implement in order to address problems specific to the communication layer of the data exchange process. These requirements are completely unaware of both the security and information features that are in use. The idea is that given a supplier has prepared a particular dataset; the requirements described in this subclause can be used to successfully convey it to the client.

| Requirement | Description | Data delivery | Collaborative ITS services |
| --- | --- | --- | --- |
| Sessionless | No session is used during the data exchange process | Y | Y |
| Session | Client and supplier negotiate and establish a session before starting to exchange information. The session parameters constitute state information shared between both stations. | Y | Y |
| Request/response | A mechanism where the client requests the data and instantly receives the response. | Y | Y |
| Delivery/response | A mechanism where the supplier initiates the data delivery process, while the client patiently waits for it. | Y | Y |
| Error handling | A mechanism that allows both client and supplier to detect that an error has occurred during the exchange process and to decide what actions should be taken to handle it. | Y | Y |
| Timely responses | The communication layer should introduce a minimum delay on the data delivery process, ideally none. | Y | Y |
| Time-out management | The ability to handle time-out situations that<br>happen during an exchange process. | Y | Y |
| Exchange quality measures (ex. response timestamp) | The messages exchanged should include extra information that allows both parties involved to measure the quality of service of the<br>communication layer. | Y | Y |
| Logging | A mechanism for storing information about exchange activities, which could then be used to analyse the whole process. | Y | Y |
| Failed data recovery | When the supplier fails to deliver the information to the client, this feature ensures that the failed data messages will be successfully delivered to the client at a later time. | Y | Y |
| Message sequence | A mechanism that allows identifying each message exchanged between two entities by including a unique sequence number. | Y | Y |
| Full reliability | A mechanism that ensures that data sent by a supplier is really received by the client provided that both client and supplier are active and have the ability to communicate.<br>This does not include any semantic validation.<br>Syntax validation is optional. | Y | Y |
| Link monitoring and control | This feature enables both parties to continually check whether the communication link works properly and act accordingly when it is broken. | Y | Y |
| On occurrence update | A supplier implementing this feature should send the information to the client as soon as it is available. | Y |  |
| Periodic update | A supplier implementing this feature should buffer all the information to be sent to a particular client for a pre-defined time period send information only when this period has elapsed. | Y |  |
| Multi-part data delivery | When the size of the information to be delivered is too large, the supplier can choose to deliver it in chunks. At the first request, the supplier returns the first data chunk. The response contains the message ID and the total number of parts (chunks) that comprise the dataset. The client then has to request each of the remaining parts of the message. | Y | Y |
| Compression | The ability to pack the same information in a smaller amount of data in order to decrease the transmission time. | Y | Y |

Table B.2 — Communication requirements

## B.3 Security requirements

The requirements described in this subclause deal with all aspects used to provide security services at any of the different communication levels, such as peer authentication, channel security and so on.

| Requirement | Description | Data delivery | Collaborative ITS services |
| --- | --- | --- | --- |
| Client<br>authentication | The act of establishing or confirming a client as *authentic*. | Y | Y |
| Client<br>authorization | The process of verifying if a client is allowed to access some resource (commonly referred to as *read access*) or execute some action (commonly referred to as *write access*). | Y | Y |
| Supplier<br>authentication | The act of establishing or confirming a supplier as<br>*authentic*. | Y | Y |
| Supplier<br>authorization | The process of verifying if a supplier is allowed to access some resource (commonly referred to as *read access*) or execute some action (commonly referred to as *write access*). | Y | Y |
| State of the<br>intended<br>recipient | The act of indicating the destination peer of a message. | Y | Y |
| Confidentiality | Ensuring that information is accessible only to those authorized to have access (ISO 27002). | Y | Y |
| Client<br>identification | A mechanism that allows a client to provide his identity. | Y | Y |
| Supplier<br>identification | A mechanism that allows a supplier to provide his identity. | Y | Y |
| Non-repudiation | A mechanism to guarantee that the sender (supplier of a client) of a message cannot later deny having sent the message. | Y | Y |
| Data Provenance | A mechanism to guarantee the hops in which data is either created or modified |  | Y |

Table B.3 — Security requirements

> [!NOTE]
>
> The methodology to assess all security requirements and a complete analysis of security features at platform independent model and implementation tools available as platform dependent model are described in Annex L, Annex M and Annex N.

## B.4 Financial/economic requirements

Although being not at the same level the requirements described in this subclause have some economic/financial impact on the actual implementation of the data exchange sub-system.

| Requirement | Description | Data<br>delivery | Collaborative ITS services |
| --- | --- | --- | --- |
| Reasonable TCO (Total Cost of<br>Ownership) | The data exchange sub-system should have a reasonable TCO (Total Cost of Ownership). | Y | Y |
| Expandability at a reasonable cost (scalability) | The data exchange sub-system should be implemented in such a way that it can be possible to increase the capacity of the system at a reasonable cost. Capacity relates to any of the system resources, such as data volumes, computation power, parallel processing, etc. | Y | Y |
| Low processing resources | It shall be possible to implement a data exchange sub-system on systems with low processing resources. | Y | Y |

Table B.4 — Financial/economic requirements
