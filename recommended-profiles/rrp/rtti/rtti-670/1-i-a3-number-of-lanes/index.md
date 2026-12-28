# DATEX II packages addressed by the RRP The types of data on infrastructure

## Road network links and their physical attributes

### Number of Lanes

The reference profile defines the minimum required information to indicate the number of lanes for road network links.

This information may be limited to regular driving lanes, or it may be extended to include additional road surface components (e.g. shoulders, medians, or auxiliary lanes). When extended, the profile should clarify which components are usable for vehicular traffic and specify their contribution to the directional traffic capacity. This ensures clarity for traffic management and related applications.

Note: As specified in ETSI TS 102 894-2, driving lanes are counted from the inner edge of the roadway, excluding the hard shoulder.

For further reference, see the [ETSI Technical Specification 102 894-2 v2.3.1](<https://www.etsi.org/deliver/etsi_ts/102800_102899/10289402/02.03.01_60/ts_10289402v020301p.pdf>).

### DATEXII Impact class

Imformation on the number of lanes is modelled as part of the DATEX II PayloadPublication package and provided via the Impact class. The Impact class can be used to indicate what influence is on (the use of/or road users on) the road.

The following image shows the contents of the Impact class as a whole.

[![Impact class](<https://docs.datex2.eu/images/rrp/rtti/Impact.png>)](<https://docs.datex2.eu/images/rrp/rtti/Impact.png>)

Specification of the number of lanes is done using the fields:

- numberOfLanesResctricted: Number of lanes to which the restriction applies
- numberOfOperationalLanes: Number of lanes available to traffic
