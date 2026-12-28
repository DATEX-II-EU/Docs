# Annex F (informative) Data delivery background: Stateless and stateful information with information life cycle management

Data related to the state of traffic related information are typically of 2 categories:

- Stateless information/data, i.e. they represent quantitative measurement of some physical evidence, sampled at certain point in time and consists in the last available value for a measure. In case of a situation it can be considered the snapshot of situation evolution that has been sampled at a certain time.
- Stateful information/data, i.e. they represent some information that is considered describing a status of the road that is persistent for some time when observed and this situation can evolve in time and will be updated according to information gathering process.

When information is observed and/or measured at certain timestamps, this is considered as sampled information**.** In this case information is sampled and its validity is referred at the sampling time and next sampling time will be considered completely new information.

[![Sampled information](<https://docs.datex2.eu/exchange-2026/images/image047.png>)](<https://docs.datex2.eu/exchange-2026/images/image047.png>)

| Key |  |
| --- | --- |
| S | sample |

Figure F.1 - Sampled information

In other cases of observed information update it can be considered as valid from the time it has been observed until a new observation which can update it. This is the case for instance of a message displayed on VMS observed at any message update time, or a road situation which is structured as a complex set of data combined in classed and attributes as in situation publication.

The latter case can be defined as stateful information. Even from sample data some processing can be implemented on these data to obtain information which can be considered valid and persistent for the road for a further period as an estimate (e.g. measured or elaborated information such as individual vehicle or average speed, vehicle flow, road ground temperature or visibility, which values are between specified threshold).

Information gathered at first can be updated and keeps its relevancy to road status for some time until it ends.

[![Stateful information](<https://docs.datex2.eu/exchange-2026/images/image048.png>)](<https://docs.datex2.eu/exchange-2026/images/image048.png>)

| Key |  |
| --- | --- |
| S | sample |
| U | update |
| E | end |

Figure F.2 - Stateful information
