# syntax=devthefuture/dockerfile-x@sha256:263815a4cfdbfdd302e6c7f5d4147e43004f456b0566ac300bf8ae468a9458b1
INCLUDE ./include/base.dockerfile
INCLUDE ./include/uv.dockerfile
INCLUDE ./include/opengl.dockerfile
INCLUDE ./include/vulkan.dockerfile
INCLUDE ./include/ffmpeg.dockerfile
INCLUDE ./include/upscayl.dockerfile

# Cache depth estimator models
RUN --mount=type=cache,target=/root/.cache/uv \
    uv pip install huggingface-hub && \
    huggingface-cli download "depth-anything/Depth-Anything-V2-small-hf"

INCLUDE ./include/torch.dockerfile
INCLUDE ./include/code.dockerfile

LABEL org.opencontainers.image.title="DepthFlow"
LABEL org.opencontainers.image.description="🌊 Images to 3D Parallax effect video"
CMD ["depthflow", "gradio"]
