# Utilman Method Automator for Windows 11

כלי אוטומטי חכם להפעלה ושחזור של **שיטת Utilman** (Sticky Keys).

## מהי שיטת Utilman?

שיטה פופולרית לאיפוס סיסמה ב-Windows.  
הרעיון: מחליפים את `utilman.exe` (הקובץ שפותח את תפריט הנגישות בלחיצה על **Win + U**) עם `cmd.exe`.  
כשלוחצים Win+U במסך הכניסה — נפתח Command Prompt עם הרשאות **SYSTEM**, ומשם אפשר לאפס סיסמה בקלות.

**יתרון**: עובד גם כשאין גישה לחשבון.  
**חיסרון**: דורש גישה פיזית.

## תכונות הסקריפט

- זיהוי אוטומטי של כל כונני Windows
- מדלג על סביבת השחזור עצמה
- אם יש רק מערכת אחת → ממשיך אוטומטית
- אם יש כמה → מציג תפריט בחירה
- Toggle: Backup / Restore

## הוראות התקנה ושימוש

### 1. הורדה
הורד את הקובץ `UtilmanSwitcher.bat` ל-USB.

### 2. שימוש

**ב-Recovery Environment:**
1. עבור ל-**Command Prompt**
2. הרץ את הסקריפט:
   ```cmd
   D:\UtilmanSwitcher.bat
