#!/bin/bash

# --- Configurações ---
INTERVAL_SECONDS=15
DURATION_MINUTES=60
OUTPUT_DIR="."


TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
OUTPUT_FILE="${OUTPUT_DIR}/docker_stats_raw_${TIMESTAMP}.log" # Salvar em .log para eficiencia


NUM_SAMPLES=$(( (DURATION_MINUTES * 60) / INTERVAL_SECONDS ))

echo "Iniciando coleta RAW de docker stats."
echo "Intervalo: ${INTERVAL_SECONDS}s, Duração: ${DURATION_MINUTES}min (${NUM_SAMPLES} amostras)."
echo "Arquivo de saída: ${OUTPUT_FILE}"
echo "---------------------------------------------------"

echo "Coleta iniciada em: ${CURRENT_TIMESTAMP}" | sudo tee "$OUTPUT_FILE" > /dev/null
echo "Formato das colunas no log: CONTAINER ID        NAME                CPU %               MEM USAGE / LIMIT     MEM %               NET I/O             BLOCK I/O           PIDS" | sudo tee -a "$OUTPUT_FILE" > /dev/null
echo "--- START OF STATS ---" | sudo tee -a "$OUTPUT_FILE" > /dev/null

for ((i=1; i<=NUM_SAMPLES; i++)); do
  CURRENT_TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")
  
  RAW_STATS_OUTPUT=$(sudo docker stats --no-stream)
  

  echo "${CURRENT_TIMESTAMP}" | sudo tee -a "$OUTPUT_FILE" > /dev/null
  echo "$RAW_STATS_OUTPUT" | sudo tee -a "$OUTPUT_FILE" > /dev/null
  echo "--- END OF SAMPLE $i ---" | sudo tee -a "$OUTPUT_FILE" > /dev/null

  echo "Amostra $i de ${NUM_SAMPLES} coletada."
  sleep "$INTERVAL_SECONDS"
done

echo "---------------------------------------------------"
echo "Coleta de dados finalizada."
echo "Dados salvos em: ${OUTPUT_FILE}"
echo "---------------------------------------------------"
