import os
import re

def remove_const(file_path, line_numbers):
    with open(file_path, 'r', encoding='utf-8') as f:
        lines = f.readlines()
    for ln in line_numbers:
        lines[ln-1] = re.sub(r'\bconst\s+', '', lines[ln-1])
    with open(file_path, 'w', encoding='utf-8') as f:
        f.writelines(lines)

remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/bookings_screen.dart', [56])
remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/connect_screen.dart', [52])
remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/home_screen.dart', [153, 561, 742])
remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/joins_screen.dart', [52])
remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/profile_screen.dart', [49])
remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/settings_screen.dart', [32, 91])
remove_const('c:/Users/pcadmin/sportconnect1/lib/screens/signup_screen.dart', [29])

tf = 'c:/Users/pcadmin/sportconnect1/lib/widgets/custom_textfield.dart'
with open(tf, 'r', encoding='utf-8') as f:
    ct = f.read()
with open(tf, 'w', encoding='utf-8') as f:
    f.write('import \'package:sportconnect1/utils/theme.dart\';\n' + ct)

print('Done')
