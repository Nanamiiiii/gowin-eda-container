# Container Image of GOWIN EDA for Distrobox
[GOWIN EDA](https://www.gowinsemi.com/en/support/home/) is the EDA tool for GOWIN Semiconductor's FPGA products.
This repository provides tools to create a container image including GOWIN EDA and dependent libraries for Distrobox.

## Usage
### Build and Launch
```
# Clone repo
git clone https://github.com/Nanamiiiii/gowin-eda-container.git
cd gowin-eda-container

# Build a container image
make build

# Create distrobox container
make create

# Launch EDA
make run
```

### Remove Distrobox Container
```
make remove
```

## ToDo
- [ ] Persist license file over the containers.

