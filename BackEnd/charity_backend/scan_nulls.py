import os

project_dir = os.getcwd()  # current working directory

print(f"🔎 Scanning {project_dir} for corrupted .py files...\n")

for root, dirs, files in os.walk(project_dir):
    for file in files:
        if file.endswith(".py"):
            path = os.path.join(root, file)
            try:
                with open(path, "rb") as f:
                    data = f.read()
                    if b"\x00" in data:
                        print(f" Corrupted file: {path}")
            except Exception as e:
                print(f"Could not read {path}: {e}")

print("\n Scan complete.")
