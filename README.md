# تمرين Flutter - Navigation & Data Passing

الاسم: سماء عبدالسلام عبدالله أحمد سعيد
القسم: هندسة برمجيات - مستوى ثالث

---

## التمرين الأول: Basic Navigation

### قمت بإنشاء
- شاشتين: HomeScreen و DetailScreen
- زر في HomeScreen يودي للـ DetailScreen (push)
- زر في DetailScreen يرجع للـ HomeScreen (pop)

### صور التنفيذ

| HomeScreen | DetailScreen |
|---|---|
| ![home](screenshots/home_screen.png) | ![detail](screenshots/detail_screen.png) |

### صور الكود

| push (الانتقال) | pop (الرجوع) |
|---|---|
| ![push](screenshots/code_push.png) | ![pop](screenshots/code_pop.png) |

---

## التمرين الثاني: Passing and Returning Data

### قمت بإنشاء
- شاشتين: DishListScreen (قائمة) و DishDetailsScreen (تفاصيل)
- ضغط على منتج ← يروح للتفاصيل مع بياناته (اسم، وصف، سعر، صورة)
- زر "رجوع مع تأكيد" ← يرسل رسالة للقائمة
- الرسالة تظهر في SnackBar

### صور التنفيذ

| قائمة المنتجات | تفاصيل المنتج | SnackBar |
|---|---|---|
| ![list](screenshots/dish_list.png) | ![details](screenshots/dish_details.png) | ![snack](screenshots/snackbar.png) |

### صور الكود

| Model | تمرير البيانات | إرجاع البيانات + SnackBar |
|---|---|---|
| ![model](screenshots/code_model.png) | ![pass](screenshots/code_pass_data.png) | ![return](screenshots/code_return_data.png) |

---