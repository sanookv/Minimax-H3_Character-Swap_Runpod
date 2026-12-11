## 🎬 ComfyUI RunPod Template — MiniMax H3 Character Swap v1.5 + SAM 3.1 Mask

> ⚠️ **คำเตือนสำคัญ (CUDA Version):** เทมเพลตนี้รองรับการ์ดจอ **CUDA 13.0 / 12.8+**  
> ในหน้าเลือก GPU ของ RunPod กรุณากด **Additional Filters** แล้วเลือก **CUDA Version: 12.8** (หรือสูงกว่า) เพื่อให้ใช้งานได้อย่างเสถียร

เทมเพลตสำเร็จรูปสำหรับใช้งาน **MiniMax H3 Character Swap LoRA v1.5** บน **ComfyUI** พร้อมติดตั้ง **SAM 3.1** และ **MaskVidExperiments** อัตโนมัติ สำหรับเปลี่ยนตัวละครในวิดีโอทั้งแบบ **คนเดียว (Ref2VA)** และ **ฉากที่มีหลายคน / ฝูงชน (SAM 3.1 Mask-Assisted)** โดยยังคงท่าทาง สีหน้า และแสงไฟจากวิดีโอต้นฉบับไว้ครบถ้วน

---

## 📦 โมเดลและปลั๊กอินที่ติดตั้งให้อัตโนมัติ

- **Diffusion Model:** `minimax_h3_ref2va_pruned_int8_convrot.safetensors`
- **Text Encoder:** `qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors`
- **Video & Audio VAE:** `minimax_h3_video_vae_int8_convrot.safetensors`, `minimax_h3_audio_vae_fp32.safetensors`
- **LoRAs:**
  - `h3_character_swap_v1.5.safetensors` (Character Swap LoRA v1.5)
  - `minimax_h3_ref2v_turbo_4step_v0.1_comfyui_bf16.safetensors` (4-Step Turbo)
  - `minimax_h3_fl2v_turbo_8step_v1.0_768p_comfyui_bf16.safetensors` (8-Step Turbo)
- **SAM 3.1 Checkpoint:** `sam3.1_multiplex_fp16.safetensors` (สำหรับ Mask และ Track ตัวละครเป้าหมาย)
- **Preview Model:** `taeh3.safetensors`
- **Custom Nodes:** `ComfyUI-VideoHelperSuite`, `ComfyUI-KJNodes`, `MaskVidExperiments` และปลั๊กอินพื้นฐานของ ComfyUI

---

## 🚀 วิธีเริ่มต้นใช้งาน Pod (ทีละขั้นตอน)

1. เติมเงินในบัญชี [RunPod](https://runpod.io) ให้เรียบร้อย
2. เลือกเทมเพลตนี้ แล้วเลือกการ์ดจอ (GPU) ที่แนะนำ:
   - **แนะนำ:** `RTX 5090 (32GB)`, `RTX PRO 6000`, `RTX PRO 4500`, หรือ `RTX 4090 (24GB)` *(แนะนำ VRAM อย่างน้อย 24GB ขึ้นไป)*
   - กด **Additional Filters** → เลือก **CUDA Version: 12.8** ขึ้นไป
3. กด **Deploy On-Demand** เพื่อสร้าง Pod
4. รอระบบดาวน์โหลดโมเดลครั้งแรก (~46 GB ใช้เวลาประมาณ 5–10 นาที) โดยสามารถเปิดดูความคืบหน้าได้ที่ปุ่ม **Connect → Port 8189** (Dashboard / Log Viewer) หรือดูในหน้า **Logs** ของ RunPod จนขึ้นข้อความ:
   `To see the GUI go to: http://0.0.0.0:8188`
5. กดปุ่ม **Connect** แล้วเลือกพอร์ตที่ต้องการ:
   - **Port 8188 (ComfyUI):** หน้าจอหลักสำหรับรัน Workflow เปลี่ยนตัวละคร
   - **Port 8189 (Dashboard / Log Viewer):** ดูสถานะการติดตั้งและดาวน์โหลดโมเดลเพิ่มเติม
   - **Port 8888 (JupyterLab):** จัดการไฟล์ อัปโหลดวิดีโอ หรือดาวน์โหลดผลลัพธ์จำนวนมาก

---

## 🎭 วิธีใช้งาน 2 Workflow หลัก

### 1. Workflow แบบตรง (`01_H3_Character_Swap_v1.5_Ref2VA.json`)
เหมาะกับ: **คลิปที่มีคนเดียว หรือฉากที่ไม่ซับซ้อน**
1. ลากไฟล์ `01_H3_Character_Swap_v1.5_Ref2VA.json` เข้ามาวางในหน้า ComfyUI
2. อัปโหลดวิดีโอต้นฉบับที่โหนด **LoadVideo** (จะถูกอ้างอิงเป็น `<Video 1>`)
3. อัปโหลดภาพตัวละครที่ต้องการเปลี่ยนใส่ที่โหนด **LoadImage** (จะถูกอ้างอิงเป็น `<Picture 1>`)
4. ตั้งค่า **H3 Character Swap LoRA v1.5** ที่ Strength `1.0` และ **Turbo LoRA** ที่ `1.0`
5. เขียน Prompt ระบุให้ชัดเจน เช่น:
   > `Replace the person in <Video 1> with the character in <Picture 1>. Keep the reference character's face, hair, outfit, and art style. Follow the source video's pose, gaze, facial expression, and movement. Preserve the original lighting, camera, and background.`
6. กด **Queue Prompt (Run)**

### 2. Workflow แบบใช้ SAM 3.1 Mask (`02_H3_Character_Swap_v1.5_SAM31_Mask.json`)
เหมาะกับ: **ฉากที่มีหลายคน (เช่น คลิปเต้นคู่) หรือฉากฝูงชน** ที่ต้องการเปลี่ยนเฉพาะบุคคลเป้าหมายโดยไม่กระทบคนอื่นในฉาก
1. ลากไฟล์ `02_H3_Character_Swap_v1.5_SAM31_Mask.json` เข้ามาวางในหน้า ComfyUI
2. อัปโหลดวิดีโอต้นฉบับที่โหนด **VHS_LoadVideo** และภาพตัวละครเป้าหมายที่ **LoadImage**
3. ที่โหนด **SAM 3.1 (`SAM3_VideoTrack`)** ให้ระบุเป้าหมายที่ต้องการแยกและติดตาม (เช่น `woman on the right` หรือ `woman in the foreground`) เพื่อสร้าง Mask เฉพาะตัวละครนั้น
4. ตรวจสอบพรีวิว Mask จากโหนด **SAM3_TrackPreview** ว่าคลุมเฉพาะบุคคลที่ต้องการเปลี่ยน
5. เขียน Prompt เช่น:
   > `Replace only the woman in the foreground in <Video 1> with the character in <Picture 1>. Keep the replacement character's identity, outfit, and art style from <Picture 1>. Preserve the source video's camera, framing, background, lighting, objects, and all other people. Match the selected woman's position, scale, pose, and movement throughout the clip. Do not show the reference sheet or its background.`
6. กด **Queue Prompt (Run)** — ระบบจะใช้ `MVEx_SubjectCrop` → เจนเฉพาะโซนเป้าหมาย → แปะกลับเนียน ๆ ด้วย `MVEx_SubjectUncrop`

---

## 💡 เคล็ดลับและข้อจำกัดที่ควรรู้

- **คลิปต้นฉบับ:** เริ่มทดสอบจากคลิปสั้น ๆ ต่อเนื่องแบบ **Single Shot (24 fps)** ก่อนขยายความยาว
- **ข้อจำกัดสำคัญ:** คลิป Vlog ที่มีการ **ตัดสลับฉากเร็ว ๆ หลายคัต (Rapid multi-cut)** อาจทำให้ตัวละครเพี้ยนหรือหลุดเฟรมได้ แนะนำให้ตัดแบ่งทีละช็อตแล้วค่อยนำมารวมกัน
- **การเก็บงาน:** ดาวน์โหลดวิดีโอผลลัพธ์จากหน้า ComfyUI หรือผ่าน JupyterLab (พอร์ต `8888` โฟลเดอร์ `/workspace/ComfyUI/output`)
- **⚠️ อย่าลืมปิด Pod:** เมื่อใช้งานเสร็จแล้ว **กด Stop หรือ Terminate Pod ทุกครั้ง** เพื่อป้องกันการถูกหักเครดิต RunPod โดยไม่จำเป็น

---

## 🙏 เครดิตและแหล่งอ้างอิง

- **Base Docker Image:** `promptalchemist/comfyui-docker-new` (อ้างอิงโครงสร้างจาก RunPod Template `hs44di56w7`)
- **MiniMax H3 & SAM 3.1 Models:** [Comfy-Org/MiniMax-H3](https://huggingface.co/Comfy-Org/MiniMax-H3) & [Comfy-Org/sam3.1](https://huggingface.co/Comfy-Org/sam3.1)
- **H3 Character Swap LoRA v1.5:** [akatz-ai/MiniMax-H3-Character-Swap-LoRA](https://huggingface.co/akatz-ai/MiniMax-H3-Character-Swap-LoRA)
- **MaskVidExperiments Custom Nodes:** [drozbay/MaskVidExperiments](https://github.com/drozbay/MaskVidExperiments)
- **Tutorial & Workflows:** [H3 Character Swap 1.5 (YouTube)](https://www.youtube.com/watch?v=LfjGcnkHkjc)
