# 🚌 Journey Planner - ASP.NET WebForms

A simple **ASP.NET WebForms** project that demonstrates form validation and a toggleable calendar for booking a journey date.  

---

## 📌 Features
- ✅ Input fields for **Name**, **Age**, and **Date of Journey**  
- ✅ **RequiredFieldValidator** to ensure fields are not left empty  
- ✅ **RangeValidator**:
  - Age must be between **5 and 65**  
  - Journey date must be within **90 days** from today  
- ✅ Calendar control with **ImageButton toggle** to select journey date  
- ✅ Uses **UpdatePanel (AJAX)** for partial page refresh when toggling calendar  
- ✅ `ValidationSettings.UnobtrusiveValidationMode = None` for compatibility  

---

## 🖥️ Technologies Used
- ASP.NET WebForms (C#)  
- .NET Framework 4.8  
- ASP.NET Validation Controls  
- UpdatePanel (AJAX)  

---

## ⚡ How It Works
1. Enter **Name** and **Age**.  
2. Click the calendar icon to select a **Date of Journey**.  
3. Validators check:  
   - Name and Age are required  
   - Age must be between 5–65  
   - Date must be within 90 days from the current date  
4. On selecting a date, it is filled into the textbox automatically.  
