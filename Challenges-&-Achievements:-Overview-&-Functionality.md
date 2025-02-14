# **Challenges & Achievements: Overview & Functionality**  

The **Challenges & Achievements** in the system enhances motivation by rewarding consistency and long-term effort in addition to the standard points awarded for individual chores. While chore completions provide immediate feedback, achievements and challenges offer **larger, structured goals** to keep kids engaged over time.

---

## **🏆 Achievements & Challenges: Key Concepts**  

1. **Achievements** – Rewards earned for completing a set number of chores over time. These are **personal milestones** for each child, such as completing **100 chores** or maintaining a **chore streak for 30 days**.  
2. **Challenges** – Time-bound goals that apply to **one or multiple kids**. These might require **completing 50 chores in a month** or working together to reach a shared goal.  

---

## **📊 Sensor Naming & Tracking**  

### **Entity Naming for Sensors**
To ensure consistency and clarity, sensors follow this format:  
- **Kid-Specific Achievements** → `sensor.kc_{kid_name}_achievement_status_{achievement_name}`  
- **Overall Challenges** → `sensor.kc_challenge_status_{challenge_name}`  

---

## **📝 How Tracking Works**  

### **1️⃣ Kid-Specific Sensors (`sensor.kc_{kid_name}_achievement_status_{achievement_name}`)**
- **State:** Tracks either a **percentage of completion** or the **number of completed chores**, depending on the achievement type.  
- **Raw Progress Attribute:** Counts the exact number of chores **claimed or approved** toward the goal.  

### **2️⃣ Overall Challenge Sensors (`sensor.kc_challenge_status_{challenge_name}`)**
- **State:** Tracks progress toward the **overall goal** when multiple kids are involved.  
- **Example:** If a challenge requires **50 chores per child in 30 days**, the sensor will track the total **number of chores completed and the percentage of progress** toward that goal.

---

## **🔄 Sensor Updates & Completion Logic**  

### **⏳ When Are Sensors Updated?**
- Automatically at the **defined update interval** (default: **every 5 minutes**).  
- **Whenever a chore is updated** (claimed, approved, or rejected).  

### **🏁 What Happens When an Achievement or Challenge is Completed?**
- **Sensor state remains at 100%** (or the final count if not percentage-based).  
- **Reward points are automatically added** when the last required chore is approved.  
- **The sensor does not reset or change states**—it remains in the completed state.  

### **🛑 What Happens to Challenges When They End?**
- If a **challenge has a time limit**, the sensor **stops tracking after the deadline**.
- No further updates occur **once the challenge is completed or expired**.

---

## **🛠️ Parent Actions: Managing Achievements & Challenges**
After an achievement or challenge is completed, parents can:  
1. **Leave the sensor as-is** for historical tracking.  
2. **Manually delete the sensor and create a new one** for a fresh challenge.  
3. **Modify or reset an existing challenge** if desired.  

---

### **🔹 Summary: How to Use Achievements & Challenges Effectively**
✔ **Use achievements** for **long-term** motivational goals (e.g., "Complete 100 chores").  
✔ **Use challenges** to create **short-term competitions or team goals** (e.g., "50 chores in a week").  
✔ **Progress is automatically tracked** and updates with chore completion.  
✔ **Rewards are given automatically when milestones are reached**.  
✔ **Challenges expire at their deadline and stop tracking progress**.  
✔ **Parents can reset or delete completed challenges as needed**.

This structured system ensures kids stay **motivated and engaged** while providing parents with a **clear and automated way to track progress**. 🚀  
