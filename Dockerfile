# Step 1: Official Python lightweight image vapra
FROM python:3.9-slim

# Step 2: Container cha aat ek working directory set kara
WORKDIR /app

# Step 3: requirements file container madhe copy kara
COPY requirements.txt .

# Step 4: Flask library install kara
RUN pip install --no-cache-dir -r requirements.txt

# Step 5: Sgla urlela application code container madhe copy kara
COPY . .

# Step 6: Container run hotana konta port open rahil te saanga
EXPOSE 5000

# Step 7: Application run karnyachi command
CMD ["python", "app.py"]