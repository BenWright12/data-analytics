
---
**AIRBNB OPEN DATA ANALYSIS DASHBOARD - CALCULATED FIELDS CALCULATIONS**

**Project: NYC Airbnb open data analysis**

**Author: Ben Wright**

**Last Updated: Feb 2026**

---
## INVESTMENT AND PRICING
// Average Price
- AVG([Price])

// Price Category
- IF [Price] < 100 THEN "Budget (<$100)"
ELSEIF [Price] <= 300 THEN "Mid-Range ($100-$300)"
ELSEIF [Price] <= 600 THEN "Upscale ($300-$600)"
ELSE "Luxury (>$600)"
END

// Count ID
- COUNT([ID])

// Most Expensive Room Type
- IF { FIXED [Room Type] : AVG([Price]) } = { FIXED : MAX({ FIXED [Room Type] : AVG([Price]) }) }
THEN [Room Type]
END

// Highest Service Fee Provider
- { FIXED : MAX(
    IF { FIXED [Host Name] : SUM([Service Fee]) } = 
       { FIXED : MAX({ FIXED [Host Name] : SUM([Service Fee]) }) }
    THEN [Host Name]
    END
)}

// Most Popular Neighbourhood Group
- { FIXED : MAX(
    IF { FIXED [Neighbourhood Group] : COUNT([ID]) } = 
       { FIXED : MAX({ FIXED [Neighbourhood Group] : COUNT([ID]) }) }
    THEN [Neighbourhood Group]
    END
)}

---
## HOST TRUST AND RELIABILITY
// % Verified Hosts
- COUNT(IF[Host Identity Verified]= 'verified' THEN[ID] END)/ COUNT([ID])

// Total Reviews
- SUM([Number Of Reviews])

## Supply and Inventory
// Most Available Room Type 
- { FIXED : MAX(
    IF { FIXED [Room Type] : AVG([Availability 365]) } = 
       { FIXED : MAX({ FIXED [Room Type] : AVG([Availability 365]) }) }
    THEN [Room Type]
    END
)}

// Guest Least Favourite Room 
- { FIXED : MAX(
    IF { FIXED [Room Type] : AVG([Review Rate Number]) } = 
       { FIXED : MIN({ FIXED [Room Type] : AVG([Review Rate Number]) }) }
    THEN [Room Type]
    END
)}

// Guest Favourite Room
- { FIXED : MAX(
    IF { FIXED [Room Type] : AVG([Review Rate Number]) } = 
       { FIXED : MAX({ FIXED [Room Type] : AVG([Review Rate Number]) }) }
    THEN [Room Type]
    END
)}

---