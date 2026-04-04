
---
**CAFE SALES DASHBOARD - CALCULATED FIELDS CALCULATIONS**

**Project: Cafe Sales Executive Monitoring**

**Author: Ben Wright**

**Last Updated: Feb 2026**

---
## REVENUE & GROWTH

// Is Top Name
- [Most Sold Item] = {MAX([Most Sold Item])}


// Is Top Payment Method
- [Payment Method] = {MAX([Payment Method])}

// Counted Rows
- COUNT([Transaction ID])

// Most Sold Item
- {FIXED[Item] : COUNT([Item])}

// Most Used Payment Method
- {FIXED[Payment Method] : COUNT([Payment Method])}

// Top Sold Item
- COUNT([Item])

---
## SYSTEM ERRORS

// Total Errors in Item
- IF [Item] = 'ERROR' THEN 1 ELSE 0 END

// Total Errors in Payment Method
- IF [Payment Method] = 'ERROR' THEN 1 ELSE 0 END

---