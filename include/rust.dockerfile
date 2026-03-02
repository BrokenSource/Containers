
# Rust toolchain and common targets
RUN --mount=type=cache,target=/root/.cache/uv \
    uv pip install rustbin
RUN uv run rustup set profile minimal
RUN uv run rustup default stable
RUN uv run rustup target add aarch64-apple-darwin
RUN uv run rustup target add aarch64-unknown-linux-gnu
RUN uv run rustup target add x86_64-apple-darwin
RUN uv run rustup target add x86_64-pc-windows-gnu
RUN uv run rustup target add x86_64-unknown-linux-gnu
