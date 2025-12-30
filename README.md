# aws10

## design notes

### aws vpc segmentation

One factor to consider is data classification as per the infosec triad
https://www.microsoft.com/en-us/security/business/security-101/what-is-information-security-infosec#three-pillars-of-InfoSec

ISO 27001/27002 does not prescribe specific ratings but FIPS 199 does - low, moderate, high.
https://nvlpubs.nist.gov/nistpubs/fips/nist.fips.199.pdf

Intents:
* moderate/high can only be in private subnets
* moderate can be in shared private subnets, high must be in dedicated private subnets for isolation
* separate subnets for compute and data
* separate subnets for eks automode (uses AWS CNI)
* separate subnets for eks workload cluster (cilium CNI encapsulation mode to remove IP exhaustion issue)

Thinking:
* moderate can egress via nat gateway and firewall, high must egress via authenticated proxy (and firewall?)

Starting point:
* in1 - ingress vpc
* out1 - egress vpc
  * internet gateway
  * firewall - firewall subnets, has firewall
  * public_compute - platform subnets, has nat gateway
  * private_compute - shared subnets, has authenticated proxy
  * public_data - shared subnets
* wl1 - workload vpc
  * private_compute - shared compute subnets
  * private_data - shared data subnets
  * private_eks

## eks

automode
* https://github.com/aws-ia/terraform-aws-eks-blueprints/tree/main/patterns/eks-automode/automode-custom-nodepools
* 

/27 for control plane subnets

## ipv4 exhaustion

kubernetes clusters are top users of IPv4 addresses
* EKS has a hybrid model where pods use IPv6 only (specifically targets IPv4 exhaustion issue) - https://docs.aws.amazon.com/eks/latest/best-practices/ipv6.html
* GKE use of the Class E range 240.0.0.0/4 - https://cloud.google.com/blog/products/containers-kubernetes/how-class-e-addresses-solve-for-ip-address-exhaustion-in-gke


## coding conventions

### aws

Influence - https://blog.avangards.io/my-quest-to-finding-the-perfect-aws-resource-naming-scheme

region abbreviations - https://docs.aws.amazon.com/global-infrastructure/latest/regions/aws-availability-zones.html
* global, use1 (N. Virginia), apse2 (Sydney), 

resource-type abbreviations
* db, role, policy, key, cert, secret, bucket, group, topic, queue, vpc, subnet, sg, natgw, alb, nlb, asg, lambda, sns, s3
* if not obvious, consider prefix of service acronym - https://tommymaynard.com/aws-service-acronyms/

environment abbreviations - prod, np, dev, test, uat, stg, qa, perf
* https://code.erpenbeck.io/azure/2022/02/09/azure-naming-conventions#servicelevelcode

<prefix>-<resource type>-<instance name>-<env>-<location>-<suffix>

`aws10-vpc-demo1-np-apse2-001`

| Component   | Description                                       | Required | Constraints       |
|-------------| ------------------------------------------------- | ---      | ----------------- |
| prefix      | Fixed prefix                                      | Yes      | [a-z][a-z0-9]{5}  |
| resource    | Resource type                                     | Yes      | [a-z0-9]{1,12}    |
| usage       | Project, workload, application, or general usage  | Yes      | [a-z0-9]{4,10}    |
| env         | Environment from enum                             | Yes      | [a-z]{1,5},       |
| region      | Resource location                                 | Yes      | [a-z0-9]{1,5}     |
| suffix      | Random suffix                                     | No       | [a-z0-9]{4}       |

tag naming
* https://docs.aws.amazon.com/tag-editor/latest/userguide/best-practices-and-strats.html#id_tags_naming_best_practices

* Use all lowercase for the words.
* Use hyphens to separate words.
* Use a prefix followed by a colon to identify the organization name or abbreviated name.

### terraform

* https://www.terraform-best-practices.com/naming
* https://developer.hashicorp.com/terraform/plugin/best-practices/naming
* https://developer.hashicorp.com/terraform/language/style

## network

https://docs.aws.amazon.com/prescriptive-guidance/latest/security-reference-architecture/network.html
* inbound/outbound/inspection vpc

https://d1.awsstatic.com/architecture-diagrams/ArchitectureDiagrams/NAT-gateway-centralized-egress-ra.pdf
https://d1.awsstatic.com/architecture-diagrams/ArchitectureDiagrams/centralized-ingress-with-alb-and-ec2-target-ra.pdf


