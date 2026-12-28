# Annex I (normative) WSDL definition

## I.1 General WSDL definition

In WSDL the normative part shall apply only to method names and input and output message type definition: URLs path and internal variable names definition may vary for any implementation.

## I.2 Snapshot Pull SOAP WSDL definition

The machine readable file for this specification can be downloaded as SnapshotPull.wsdl at XXXX

## I.3 Snapshot Push SOAP WSDL definition

The machine readable file for this specification can be downloaded as SnapshotPush.wsdl at XXXX

## I.4 Simple Push SOAP WSDL definition

The machine readable file for this specification can be downloaded as SimplePush.wsdl at XXXX

## I.5 Stateful Push SOAP WSDL definition

The machine readable file for this specification can be downloaded as StatefulPush.wsdl at XXXX

## I.6 Simple CIS SOAP WSDL definition

The machine readable file for this specification can be downloaded as SimpleCIS.wsdl at XXXX

> [!NOTE]
>
> The WSDL implements both Service Requester and Service Provider WSDL interface, which can be implemented separately on each agent interface.

## I.7 Stateful CIS WSDL definition

The machine readable file for this specification can be downloaded as StatefulCIS.wsdl at XXXX

The WSDL implements both Service Requester and Service Provider WSDL interface, which can be implemented separately on each agent interface.

## I.8 Full Exchange WSDL definition

Despite all services are implemented in each FEP+EP defined pattern, it's possible to combine Push, Pull Services as well as CIS Service Request and Feedback services in the same webserver for a node acting both as a client and as provider. For this purpose a "FULL Exchange" WSDL interface definition is provided as a merging of all methods implemented in the various FEP+EP pattern. It is intended for management of exchange information FEP + EP and implementation of their features, the specification which are defined at each single FEP+EP pattern applies.

The machine readable file for the extended union of all FEP+EP implementation described in this document can be downloaded as FULLExchange.wsdl at XXXX
