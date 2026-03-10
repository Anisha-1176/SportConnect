import os
import re

def process_file(file_path):
    with open(file_path, 'r', encoding='utf-8') as f:
        content = f.read()
    content = re.sub(r'\bconst\s+(Padding|Center|Align|Text|SizedBox|Icon|Row|Column|Container|Stack|Positioned|Expanded|ListTile|Divider|TextField|InputDecoration|TextStyle|BorderSide)\b', r'\1', content)
    with open(file_path, 'w', encoding='utf-8') as f:
        f.write(content)

for root, dirs, files in os.walk('c:/Users/pcadmin/sportconnect1/lib/screens/'):
    for file in files:
        if file.endswith('.dart'):
            process_file(os.path.join(root, file))

print('Done')
