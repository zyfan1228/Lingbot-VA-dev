docker run -it \
    --name lingbot-va \
    --gpus all \
    --env NVIDIA_DRIVER_CAPABILITIES=all \
    --device /dev/dri:/dev/dri \
    --shm-size 64G \
    -v /mnt/data/fanzhuoyao/projs/lingbot-va:/workspace/lingbot-va \
    -v /mnt/data/fanzhuoyao/projs/RoboTwin:/workspace/RoboTwin \
    -v /mnt/data/fanzhuoyao/data_library:/data_library \
    -v /mnt/data/fanzhuoyao/model_library:/model_library \
    -w /workspace \
    swr.cn-north-4.myhuaweicloud.com/ddn-k8s/docker.io/nvidia/cuda:12.6.3-cudnn-devel-ubuntu22.04 \
    /bin/bash