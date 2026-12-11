#!/bin/bash
set -e

# Hook executed right before ComfyUI starts inside /notebooks/start.sh
# Ensures MaskVidExperiments custom node and Character Swap v1.5 workflows are installed.
cat << 'EOF' > /notebooks/post_setup_character_swap.sh
#!/bin/bash
echo "=== Setting up H3 Character Swap v1.5 extras ===" | tee -a /workspace/logs/comfyui.log

# 1. Install drozbay/MaskVidExperiments (required for SAM 3.1 Mask workflow)
if [ ! -d "/workspace/ComfyUI/custom_nodes/MaskVidExperiments" ]; then
    echo "Cloning MaskVidExperiments..." | tee -a /workspace/logs/comfyui.log
    git clone --depth=1 https://github.com/drozbay/MaskVidExperiments.git /workspace/ComfyUI/custom_nodes/MaskVidExperiments 2>&1 | tee -a /workspace/logs/comfyui.log
else
    echo "MaskVidExperiments already exists, skipping clone." | tee -a /workspace/logs/comfyui.log
fi

# 2. Copy bundled workflows into ComfyUI user workflows folder
WORKFLOW_DIR="/workspace/ComfyUI/user/default/workflows"
mkdir -p "$WORKFLOW_DIR"
if [ -d "/notebooks/workflows" ]; then
    cp -n /notebooks/workflows/*.json "$WORKFLOW_DIR/" 2>/dev/null || true
    echo "Bundled Character Swap v1.5 workflows copied to $WORKFLOW_DIR" | tee -a /workspace/logs/comfyui.log
fi
EOF
chmod +x /notebooks/post_setup_character_swap.sh

# Inject hook into /notebooks/start.sh right before ComfyUI launches (idempotent)
if ! grep -q "post_setup_character_swap.sh" /notebooks/start.sh; then
    sed -i 's|echo "Starting ComfyUI on port 8188..."|/notebooks/post_setup_character_swap.sh\necho "Starting ComfyUI on port 8188..."|' /notebooks/start.sh
fi

# If local bundled model_config exists and MODELS_CONFIG_URL is not overridden, use it
if [ -z "$MODELS_CONFIG_URL" ] && [ -f "/notebooks/model_config_h3_character_swap.json" ]; then
    cp -f /notebooks/model_config_h3_character_swap.json /workspace/models_config.json
    export MODELS_CONFIG_URL="/workspace/models_config.json"
fi

exec /notebooks/start.sh
