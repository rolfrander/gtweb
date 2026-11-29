IMAGE := gtweb-dev

.PHONY: build run

build:
	docker build -t $(IMAGE) .

run:
	docker run --rm -it -p 1313:1313 -v "$(CURDIR)":/src $(IMAGE)
