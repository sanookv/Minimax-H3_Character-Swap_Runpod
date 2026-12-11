# MiniMax H3 Character Swap v1.5 + SAM 3.1 Mask — RunPod Template

โปรเจกต์นี้สร้าง **RunPod Template** สำหรับใช้งาน **MiniMax H3 Character Swap LoRA v1.5** บน **ComfyUI** พร้อมรองรับทั้ง **2 Workflow** จากวิดีโอ [H3 Character Swap 1.5: 2 Workflows for Face Swaps, Expressions & Crowds](https://www.youtube.com/watch?v=LfjGcnkHkjc) โดยออกแบบโครงสร้างให้เหมือนกับ RunPod Template อ้างอิง [`hs44di56w7`](https://console.runpod.io/hub/template/hs44di56w7) (`Alchemist ComfyUI Oneclick H3 Cuda 13.0`)

---

## 📁 โครงสร้างไฟล์ในโปรเจกต์

| ไฟล์ / โฟลเดอร์ | หน้าที่ |
| --- | --- |
| [`model_config_h3_character_swap.json`](model_config_h3_character_swap.json) | ไฟล์รายชื่อโมเดลทั้งหมดที่จะถูกดาวน์โหลดอัตโนมัติผ่าน `MODELS_CONFIG_URL` (MiniMax H3 Ref2VA, Qwen3-VL, VAEs, Character Swap v1.5 LoRA, Turbo LoRAs, SAM 3.1, TAEH3) |
| [`runpod_template.json`](runpod_template.json) | สเปกค่าคอนฟิกทั้งหมดสำหรับสร้าง Template บน RunPod Console |
| [`RUNPOD_TEMPLATE_README_TH.md`](RUNPOD_TEMPLATE_README_TH.md) | คำอธิบายภาษาไทยสำเร็จรูป สำหรับนำไปวางในช่อง **README** ของ RunPod Template |
| [`workflows/01_H3_Character_Swap_v1.5_Ref2VA.json`](workflows/01_H3_Character_Swap_v1.5_Ref2VA.json) | **Workflow 1:** เปลี่ยนตัวละครแบบตรง (Ref2VA) ปรับชื่อไฟล์โมเดลให้ตรงกับเทมเพลตพร้อมใช้ทันที |
| [`workflows/02_H3_Character_Swap_v1.5_SAM31_Mask.json`](workflows/02_H3_Character_Swap_v1.5_SAM31_Mask.json) | **Workflow 2:** เปลี่ยนตัวละครแบบใช้ **SAM 3.1 Mask + MaskVidExperiments** สำหรับฉากหลายคน / เต้นคู่ / ฝูงชน ปรับชื่อไฟล์โมเดลให้พร้อมใช้ทันที |
| [`Dockerfile`](Dockerfile) & [`entrypoint.sh`](entrypoint.sh) | *(ทางเลือก)* สำหรับผู้ที่ต้องการ Build Docker Image ของตัวเองโดยสืบทอดจาก `promptalchemist/comfyui-docker-new:latest` |

---

## 🛠️ วิธีสร้าง RunPod Template (เลือกได้ 2 วิธี)

### วิธีที่ 1: สร้างบน RunPod Console โดยตรง (แนะนำ — ไม่ต้อง Build Docker เอง)

1. **ใช้ลิงก์ Raw URL ของไฟล์ `model_config_h3_character_swap.json` จาก Repository นี้** โดยตรง:
   ```text
   https://raw.githubusercontent.com/sanookv/Minimax-H3_Character-Swap_Runpod/main/model_config_h3_character_swap.json
   ```
2. เข้าไปที่ [RunPod Console → Templates](https://console.runpod.io/user/templates) แล้วกด **New Template**
3. กรอกค่าต่าง ๆ ตามตารางด้านล่าง (อ้างอิงโครงสร้างเดียวกับ [`hs44di56w7`](https://console.runpod.io/hub/template/hs44di56w7)):

| ช่องตั้งค่า (Field) | ค่าที่ต้องกรอก |
| --- | --- |
| **Template Name** | `ComfyUI MiniMax H3 Character Swap v1.5 (SAM 3.1 Mask) CUDA 13.0` |
| **Template Type** | `Pod` |
| **Container Image** | `promptalchemist/comfyui-docker-new:latest` |
| **Container Start Command** (`dockerArgs`) | วางคำสั่งด้านล่างนี้ (เพื่อติดตั้งปลั๊กอิน `drozbay/MaskVidExperiments` ให้อัตโนมัติ) |
| **Container Disk** | `150` GB |
| **Volume Disk** | `150` GB |
| **Volume Mount Path** | `/workspace` |
| **Expose HTTP Ports** | `8189,8188,8888` |
| **Environment Variable 1** | Key: `MODELS_CONFIG_URL` <br> Value: `https://raw.githubusercontent.com/sanookv/Minimax-H3_Character-Swap_Runpod/main/model_config_h3_character_swap.json` |
| **Environment Variable 2** | Key: `USE_SAGE_ATTENTION` <br> Value: `false` |
| **README** | คัดลอกเนื้อหาทั้งหมดจากไฟล์ [`RUNPOD_TEMPLATE_README_TH.md`](RUNPOD_TEMPLATE_README_TH.md) มาวาง |

**Container Start Command (`dockerArgs`):**
```bash
bash -c 'sed -i "s|echo \"Starting ComfyUI on port 8188...\"|[ -d /workspace/ComfyUI/custom_nodes/MaskVidExperiments ] \|\| git clone --depth=1 https://github.com/drozbay/MaskVidExperiments.git /workspace/ComfyUI/custom_nodes/MaskVidExperiments\necho \"Starting ComfyUI on port 8188...\"|" /notebooks/start.sh && exec /notebooks/start.sh'
```

4. กด **Save Template** (และสามารถกด Publish ไปยัง RunPod Hub เพื่อให้ได้ลิงก์แบบ `https://console.runpod.io/hub/template/<id>` ได้ทันที)

---

### วิธีที่ 2: Build Docker Image เอง (รวม Workflow และ Config ไว้ใน Image เลย)

หากต้องการให้ผู้ใช้งานกด Deploy แล้วมีทั้งโมเดล, `MaskVidExperiments`, และไฟล์ Workflow ทั้ง 2 ไฟล์อยู่ใน ComfyUI ทันทีโดยไม่ต้องตั้ง `dockerArgs` หรือ `MODELS_CONFIG_URL`:

```bash
docker build -t <YOUR_DOCKERHUB_USER>/comfyui-minimax-h3-character-swap:latest .
docker push <YOUR_DOCKERHUB_USER>/comfyui-minimax-h3-character-swap:latest
```

จากนั้นใน RunPod Template ให้ตั้ง:
- **Container Image:** `<YOUR_DOCKERHUB_USER>/comfyui-minimax-h3-character-swap:latest`
- **Container Start Command:** *(เว้นว่างไว้เหมือน `hs44di56w7`)*
- **Container Disk:** `150` GB / **Volume Disk:** `150` GB / **Volume Mount Path:** `/workspace`
- **Expose HTTP Ports:** `8189,8188,8888`
- **Environment Variable:** `USE_SAGE_ATTENTION=false`

---

## 📦 รายการโมเดลที่ดาวน์โหลดให้อัตโนมัติ (~46 GB)

| โฟลเดอร์ใน ComfyUI | ชื่อไฟล์โมเดล | ขนาดโดยประมาณ | หน้าที่ |
| --- | --- | --- | --- |
| `models/diffusion_models/` | `minimax_h3_ref2va_pruned_int8_convrot.safetensors` | ~21.0 GB | โมเดลหลัก MiniMax H3 Ref2VA (INT8) |
| `models/text_encoders/` | `qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors` | ~15.7 GB | Text/Vision Encoder (Qwen3-VL 32B NVFP4) |
| `models/vae/` | `minimax_h3_video_vae_int8_convrot.safetensors` | ~2.8 GB | Video VAE (INT8) |
| `models/vae/` | `minimax_h3_audio_vae_fp32.safetensors` | ~0.6 GB | Audio VAE (FP32) |
| `models/loras/` | `h3_character_swap_v1.5.safetensors` | ~0.16 GB | **H3 Character Swap LoRA v1.5** |
| `models/loras/` | `minimax_h3_ref2v_turbo_4step_v0.1_comfyui_bf16.safetensors` | ~2.0 GB | 4-Step Ref2V Turbo LoRA (เร่งความเร็ว) |
| `models/loras/` | `minimax_h3_fl2v_turbo_8step_v1.0_768p_comfyui_bf16.safetensors` | ~2.0 GB | 8-Step Turbo LoRA (ทางเลือกสำหรับงานละเอียด) |
| `models/checkpoints/` | `sam3.1_multiplex_fp16.safetensors` | ~1.75 GB | **SAM 3.1** สำหรับแยกและติดตามตัวละครเป้าหมาย |
| `models/vae_approx/` | `taeh3.safetensors` | ~22 MB | Live Preview ระหว่าง Sampling |

---

## 📖 คู่มือการใช้งานบน RunPod (ภาษาไทย)

### ขั้นตอนที่ 1: เปิดใช้งาน Pod
1. เปิดลิงก์ RunPod Template ของคุณ (หรือเลือกจาก My Templates)
2. เลือกการ์ดจอ (GPU) ที่มี VRAM **อย่างน้อย 24GB ขึ้นไป** (แนะนำ: **RTX 5090**, **RTX 4090**, **RTX PRO 4500**, **RTX PRO 6000**)
3. กด **Additional Filters** → เลือก **CUDA Version: 12.8** ขึ้นไป *(สำคัญมาก เพราะ Image ใช้ PyTorch CUDA 13.0)*
4. กด **Deploy On-Demand**
5. เปิดดูสถานะการติดตั้งและดาวน์โหลดโมเดลที่ **Connect → Port 8189** (Dashboard / Log Viewer) หรือหน้า **Logs** รอจนขึ้น:
   ```text
   To see the GUI go to: http://0.0.0.0:8188
   ```
6. กด **Connect → Port 8188** เพื่อเข้าใช้งาน **ComfyUI**

### ขั้นตอนที่ 2: เลือกใช้ Workflow ให้เหมาะกับงาน

#### 🔹 Workflow 1: `01_H3_Character_Swap_v1.5_Ref2VA.json` (เปลี่ยนตัวละครแบบตรง)
- **เหมาะกับ:** คลิปที่มีนักแสดง 1 คน หรือฉากที่ไม่ซับซ้อน ต้องการความรวดเร็ว
- **วิธีใช้:**
  1. ลากไฟล์ `workflows/01_H3_Character_Swap_v1.5_Ref2VA.json` เข้าหน้า ComfyUI
  2. ใส่วิดีโอต้นฉบับในโหนด `LoadVideo` (`<Video 1>`) และภาพตัวละครใหม่ในโหนด `LoadImage` (`<Picture 1>`)
  3. ตรวจสอบค่า `LoraLoaderModelOnly`:
     - `h3_character_swap_v1.5.safetensors` = `1.0`
     - `minimax_h3_ref2v_turbo_4step_v0.1_comfyui_bf16.safetensors` = `1.0`
  4. ปรับ Prompt อธิบายตัวละครที่ต้องการเปลี่ยน แล้วกด **Run**

#### 🔹 Workflow 2: `02_H3_Character_Swap_v1.5_SAM31_Mask.json` (SAM 3.1 Mask-Assisted)
- **เหมาะกับ:**
  - **ฉากที่มีหลายคน (Multi-person / Duet):** เช่น คลิปเต้นคู่ ต้องการเปลี่ยนเฉพาะคนทางขวาเป็นตัวละครอนิเมะ โดยให้คนทางซ้ายยังคงเป็นคนจริง 100%
  - **ฉากฝูงชน (Crowds):** เปลี่ยนเฉพาะคนที่กำลังเดินอยู่ตรงกลาง โดยไม่กระทบคนเดินผ่านไปมาด้านหลัง
  - **การถ่ายทอดสีหน้าและแสงไฟ (Expression & Dynamic Lighting):** คงการขยับสายตา คิ้ว ปาก และแสงไฟกระพริบ/เงามืดของฉากเดิมไว้
- **วิธีใช้:**
  1. ลากไฟล์ `workflows/02_H3_Character_Swap_v1.5_SAM31_Mask.json` เข้าหน้า ComfyUI
  2. ใส่วิดีโอต้นฉบับที่โหนด `VHS_LoadVideo` และภาพตัวละครใหม่ที่โหนด `LoadImage`
  3. พิมพ์คำอธิบายระบุตัวบุคคลในโหนด **SAM 3.1 (`SAM3_VideoTrack`)** เช่น `woman in the foreground`, `dancer on the right`
  4. เช็กผล Mask ที่ `SAM3_TrackPreview` (หากมีจุดรบกวน โหนด `MVEx_MaskCleanup` จะช่วยเก็บขอบให้สะอาดอัตโนมัติ)
  5. ปรับ Prompt ให้ระบุเป้าหมายตรงกับ Mask เช่น:
     > `Replace only the woman in the foreground in <Video 1> with the character in <Picture 1>. Keep the replacement character's identity, outfit, and art style from <Picture 1>. Preserve the source video's camera, framing, background, lighting, objects, and all other people. Match the selected woman's position, scale, pose, and movement throughout the clip. Do not show the reference sheet or its background.`
  6. กด **Run** — ระบบจะครอปเฉพาะโซนตัวละครด้วย `MVEx_SubjectCrop`, สร้างด้วย MiniMax H3 + Character Swap v1.5, แล้วแปะกลับเข้าวิดีโอต้นฉบับอย่างเนียนตาด้วย `MVEx_SubjectUncrop`

### ขั้นตอนที่ 3: ข้อควรระวังและข้อจำกัดจากวิดีโอ
- **คลิปตัดต่อเร็วหลายคัต (Rapid Multi-cut Vlogs):** LoRA ตัวนี้อาจมีอาการเพี้ยนหรือหลุดตัวละครเมื่อฉากตัดเปลี่ยนมุมกล้องกะทันหัน แนะนำให้ใช้กับคลิปต่อเนื่อง (Single continuous shot, 24 fps)
- **การเชื่อมต่อพอร์ต:**
  - `8188`: ComfyUI
  - `8189`: Dashboard / Log Viewer (ใช้ดู Log และโหลดโมเดลเพิ่มได้)
  - `8888`: JupyterLab (สำหรับจัดการไฟล์/ดาวน์โหลด Output)
- **⚠️ ปิด Pod ทุกครั้งหลังใช้งาน:** กด **Stop** หรือ **Terminate Pod** บน RunPod Console เพื่อไม่ให้เสียค่าเช่า GPU ทิ้งไว้โดยเปล่าประโยชน์
