# --- Giai đoạn 1: Build ---
FROM node:20-alpine AS builder

# Cài đặt pnpm
RUN npm install -g pnpm

WORKDIR /app

# Copy file định nghĩa package trước để tận dụng cache của Docker
COPY package.json pnpm-lock.yaml ./

# Cài đặt dependencies
RUN pnpm install --frozen-lockfile

# Copy toàn bộ code nguồn vào
COPY prisma ./prisma/
COPY . .

# Quan trọng: Tạo Prisma Client (Generate)
RUN pnpm prisma generate

# Build dự án NestJS
RUN pnpm build

# --- Giai đoạn 2: Run (Production) ---
FROM node:20-alpine AS runner

# Cài pnpm lại ở môi trường này
RUN npm install -g pnpm

WORKDIR /app

# Copy file package vào để cài dependencies production
COPY package.json pnpm-lock.yaml ./

# Chỉ cài dependencies cần thiết để chạy (bỏ qua devDependencies như @types, eslint...)
RUN pnpm install --prod --frozen-lockfile

# Copy file build từ giai đoạn 1 sang
COPY --from=builder /app/dist ./dist
# Copy thư mục prisma để chạy migrate nếu cần
COPY --from=builder /app/prisma ./prisma

# Generate lại Prisma Client cho môi trường này (đảm bảo tương thích OS)
RUN pnpm prisma generate

# Mở cổng 3000
EXPOSE 3000

# Lệnh chạy ứng dụng
CMD ["node", "dist/main.js"]