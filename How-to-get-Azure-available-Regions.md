[2021.11.12. 현재]

- [Install azure cli] az
  ```
  curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
  ```

- [Get Regions] only Physical Regions
  ```
  az account list-locations --query "sort_by([?metadata.regionType=='Physical'].{Name:name}, &Name)" -o table
  ```
  **Result: 47 Regions (However, Not all available for us)**
  ```
	Name
	------------------
	australiacentral
	australiacentral2
	australiaeast
	australiasoutheast
	brazilsouth
	brazilsoutheast
	canadacentral
	canadaeast
	centralindia
	centralus
	centraluseuap
	eastasia
	eastus
	eastus2
	eastus2euap
	francecentral
	francesouth
	germanynorth
	germanywestcentral
	japaneast
	japanwest
	jioindiacentral
	jioindiawest
	koreacentral
	koreasouth
	northcentralus
	northeurope
	norwayeast
	norwaywest
	southafricanorth
	southafricawest
	southcentralus
	southeastasia
	southindia
	swedencentral
	switzerlandnorth
	switzerlandwest
	uaecentral
	uaenorth
	uksouth
	ukwest
	westcentralus
	westeurope
	westindia
	westus
	westus2
	westus3
  ```

- **[Restricted Regions]**
  - ref) https://docs.microsoft.com/en-us/azure/best-practices-availability-paired-regions
  ```
  (*) Certain regions are access restricted to support specific customer scenarios, for example in-country disaster recovery. 
  These regions are available only upon request by creating a new support request in the Azure portal.
  ```
  - list from https://docs.microsoft.com/en-us/azure/best-practices-availability-paired-regions
  ```
  Australia Central 2*
  Brazil Southeast*
  France South*
  Germany North*
  Norway West*
  South Africa West*
  Switzerland West*
  UAE Central*
  
  US DoD East*
  US DoD Central*
  US Gov Arizona*
  US Gov Texas*
  US Gov Iowa*
  US Gov Virginia*
  US Gov Virginia*
  US Gov Texas*
  ```

**[Default Usable Regions] 39 Region (=47-8)**

  ```
	Name
	------------------
	australiacentral
	~~australiacentral2~~
	australiaeast
	australiasoutheast
	brazilsouth
	~~brazilsoutheast~~
	canadacentral
	canadaeast
	centralindia
	centralus
	centraluseuap
	eastasia
	eastus
	eastus2
	eastus2euap
	francecentral
	~~francesouth~~
	~~germanynorth~~
	germanywestcentral
	japaneast
	japanwest
	jioindiacentral
	jioindiawest
	koreacentral
	koreasouth
	northcentralus
	northeurope
	norwayeast
	~~norwaywest~~
	southafricanorth
	~~southafricawest~~
	southcentralus
	southeastasia
	southindia
	swedencentral
	switzerlandnorth
	~~switzerlandwest~~
	~~uaecentral~~
	uaenorth
	uksouth
	ukwest
	westcentralus
	westeurope
	westindia
	westus
	westus2
	westus3
  ```
