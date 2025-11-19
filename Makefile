IMAGE_NAME ?= gowin-eda-container
EDA_VER ?= v1.9.12
CONTAINER_NAME ?= gowin-eda

DOCKER ?= docker
DISTROBOX ?= distrobox

.PHONY: build
build: docker/Dockerfile docker/launch_ide
	$(DOCKER) build -t $(IMAGE_NAME):$(EDA_VER) ./docker

.PHONY: create
create:
	$(DISTROBOX) create --image $(IMAGE_NAME):$(EDA_VER) --name $(CONTAINER_NAME)

.PHONY: run
run:
	$(DISTROBOX) enter $(CONTAINER_NAME) -- launch_ide

.PHONY: enter
enter:
	$(DISTROBOX) enter $(CONTAINER_NAME)

.PHONY: remove
remove:
	$(DISTROBOX) rm $(CONTAINER_NAME)
