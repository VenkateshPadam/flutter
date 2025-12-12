
Question 17 - Start and End Date Picker (End = Start - 29 days)

Files:
- main.dart : Flutter app demonstrating selection of a start date and automatic calculation of end date (29 days before start).

How it works:
1. User taps "Pick Start Date" to open the date picker and choose a start date.
2. After selection, the app computes endDate = startDate.subtract(Duration(days: 29)).
3. "View End Date" opens a date picker prefilled with the computed end date (read-only by restricting firstDate and lastDate to the computed value).
4. The selected dates are shown in ISO format (YYYY-MM-DD).

Notes:
- This demo uses Flutter's built-in showDatePicker. You can replace it with any date picker package if needed.
- The logic ensures end date is exactly 29 days earlier than start date as required.
