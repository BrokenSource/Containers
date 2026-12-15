
# Rust toolchain and common targets
# RUN --mount=type=cache,target=/root/.cache/uv \
#     uv pip install rustbin # Fixme
RUN rustup set profile minimal
RUN rustup default stable
RUN rustup target add aarch64-apple-darwin
RUN rustup target add aarch64-unknown-linux-gnu
RUN rustup target add x86_64-apple-darwin
RUN rustup target add x86_64-pc-windows-gnu
RUN rustup target add x86_64-unknown-linux-gnu
