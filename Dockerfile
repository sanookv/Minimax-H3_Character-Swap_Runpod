FROM promptalchemist/comfyui-docker-new:latest

WORKDIR /notebooks

# Copy Character Swap v1.5 model configuration, workflows, and wrapper entrypoint
COPY model_config_h3_character_swap.json /notebooks/model_config_h3_character_swap.json
COPY workflows/ /notebooks/workflows/
COPY entrypoint.sh /notebooks/entrypoint.sh

# Normalize line endings in case built on Windows and make executable
RUN sed -i 's/\r$//' /notebooks/entrypoint.sh \
    && chmod +x /notebooks/entrypoint.sh

ENV MODELS_CONFIG_URL="/workspace/models_config.json"
ENV USE_SAGE_ATTENTION="false"

EXPOSE 8188 8888 8189
CMD ["/notebooks/entrypoint.sh"]
