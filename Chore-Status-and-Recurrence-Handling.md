# Chore Status and Recurrence Handling

## **Overview**
Managing household chores effectively requires a **clear system for tracking status, due dates, and recurrence**. This guide outlines how chores progress through different states, how they reset, and how recurrence impacts chore availability.

### **Key Concepts:**
✅ **Chore Status Tracking** – Ensuring tasks move from pending to completion and approval.  
✅ **Due Date Handling** – Understanding how chores become overdue and reset.  
✅ **Recurrence Rules** – How daily, weekly, or monthly chores reset and maintain their schedules.  
✅ **Multiple Claims** – Managing chores that can be completed multiple times per day.  

This guide covers three main use cases:  
1. **Chores without due dates or recurrence** – Simple ad-hoc tasks.  
2. **Chores with due dates but no recurrence** – Single tasks that can become overdue.  
3. **Chores with both due dates and recurrence** – Scheduled chores that can become overdue and reset at specific intervals.  

## Use Case 1: Chore with No Due Date and No Recurrence  
A non-recurring chore with **no due date** remains in a pending state until completed and approved. After approval, it resets to **pending at midnight**.

### Scenarios and Status Transitions
| Scenario                | Status Before | Who Performs Action | Action Taken               | Status After  | Next Steps |
|-------------------------|--------------|---------------------|----------------------------|---------------|------------|
| Chore completed        | pending      | User                | Marks chore as completed  | claimed       | Approval needed |
| Chore approved         | claimed      | User                | Approval is given         | approved      | Remains approved until midnight |
| Midnight passes        | approved     | System              | Resets status             | pending       | Chore remains available for future assignment |
| Chore not completed    | pending      | User/System         | No action taken           | Stays pending | Stays in list until completed |

### Key Points
✅ **No due date, so it never becomes overdue.**  
✅ **Once approved, it remains approved until midnight.**  
✅ **At midnight, the system resets it to pending**, making it available for the next cycle.  

---

## Use Case 2: Chore with a Due Date and No Recurrence  
A non-recurring chore **with a due date** can become **overdue** if not completed on time. Once approved, it resets to **pending at midnight**, with the due date cleared.

### Scenarios and Status Transitions
| Scenario                      | Status Before | Who Performs Action | Action Taken                         | Status After            | Next Steps |
|--------------------------------|--------------|---------------------|--------------------------------------|-------------------------|------------|
| Chore completed prior to due date | pending      | User                | Marks chore as completed            | claimed                 | Approval needed |
| Chore due date missed         | pending      | System              | Due date passes without completion  | overdue                 | Needs completion |
| Chore completed after due date | overdue      | User                | Marks chore as completed            | claimed                 | Approval needed |
| Chore approved on or before due date | claimed | User                | Approval is given                    | approved                | Remains approved until midnight |
| Chore approved after due date | claimed      | User                | Approval is given                    | **pending, due_date = null** | Due date is cleared immediately |
| Midnight passes               | approved     | System              | Resets status and clears due date    | **pending, due_date = null** | Chore remains available for future assignment |

### Key Points
✅ **A due date means the chore can become overdue.**  
✅ **Overdue chores must be completed and approved to reset.**  
✅ **At midnight, claimed or approved chores reset to pending, clearing the due date.**  
✅ **Approvals after the due date immediately reset the due date to null.**  

---

## Use Case 3: Chore with a Due Date and Recurrence (Daily, Weekly, or Monthly)  
This use case applies to **all recurring chores**, whether **daily, weekly, or monthly**. The system follows the same behavior across these frequencies, with the due date advancing at **midnight** based on the recurrence schedule.

**Note that chores without a due date, but with recurrence, use the date created to determine the ongoing schedule.**

### Scenarios and Status Transitions
| Scenario                          | Status Before | Who Performs Action | Action Taken                         | Status After             | Next Steps |
|-----------------------------------|--------------|---------------------|--------------------------------------|--------------------------|------------|
| Chore completed prior to due date | pending      | User                | Marks chore as completed            | claimed                  | Approval needed |
| Chore due date missed             | pending      | System              | Due date passes without completion  | overdue                  | Needs completion |
| Chore completed after due date    | overdue      | User                | Marks chore as completed            | claimed                  | Approval needed |
| Chore approved on or before due date | claimed | User                | Approval is given                    | approved                 | Remains approved until midnight |
| Chore approved after due date     | overdue      | User                | Approval is given                    | claimed                  | Remains claimed until midnight |
| Midnight passes                   | approved/claimed | System | Resets status, sets new due date for next recurrence | **pending, due_date = next recurrence** | Chore is ready for the next scheduled recurrence |

### Key Points
✅ **All Recurring Chores in Approved or Claimed Status Reset at Midnight of Their Due Date**  
- Whether **daily, weekly, or monthly**, the system **advances the due date** at midnight to the **next scheduled recurrence**.  
- 🔹 **If a kid claims a chore but it doesn’t get approved before midnight of the due date, the chore will be scheduled to the next recurring date and go back to pending.**  
- 🔹 **Workaround:** Parents can manually grant points if they missed an approval before midnight.  

✅ **Late Approvals Do Not Immediately Reset the Chore**
- The scenario for this is typically when an overdue chore gets approved. 
- If a **chore is approved after its due date**, it **remains in the claimed state until midnight**, instead of resetting immediately.  
- 🔹 **If a chore is daily recurring, the kid won’t be able to claim it again the next day after the midnight reset.**  
- 🔹 **Options:** Parents can either manually grant points or use the **Overdue Chore Reset Service** to reset the chore manually.  

---

## Multiple Claims Per Day Handling  
Some chores allow **multiple claims per day**, meaning a user can **claim and complete the same chore multiple times** before midnight.

✅ **If a chore allows multiple claims per day:**  
- **It remains in the approved state**, but the system **still allows it to be claimed again** within the same day.  
- The **approval status does not block further claims**, and points are awarded for each successful claim.  

✅ **If a chore does NOT allow multiple claims per day:**  
- Once it is **claimed and approved, no further claims can be made** until midnight.  
- If a user tries to claim it again, the system **prevents the action** and indicates the chore has already been completed for the day.  

✅ **Midnight Reset Behavior:**  
- **All chores, regardless of multiple claims setting, reset at midnight** to pending with the next scheduled due date (if applicable).  
