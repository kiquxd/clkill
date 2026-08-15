.PHONY: run test

test:
	mkdir -p build && \
	cd build && \
	cmake .. && \
	cmake --build . && \
	ctest --output-on-failure

run:
	gcc src/main.c -o shell && ./shell

clean:
	rm -rf build shell
