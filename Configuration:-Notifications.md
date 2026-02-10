# Notifications Overview

The KidsChores integration sends mobile notifications through Home Assistant's companion app to keep kids and parents informed about chore activity, reward claims, and gamification milestones.

---

## Notification Events & Recipients

The integration sends **16 different notification types** across 4 categories:

### Chore Notifications

| Event                 | Trigger                          | Recipients    | Actionable                                      | Auto-Clear                              |
| --------------------- | -------------------------------- | ------------- | ----------------------------------------------- | --------------------------------------- |
| **Chore Claimed**     | Kid presses claim button         | Parents       | Yes - Approve/Disapprove/Remind                 | Yes - On approve/disapprove             |
| **Chore Approved**    | Parent approves claimed chore    | Kid + Parents | No                                              | No                                      |
| **Chore Disapproved** | Parent disapproves claimed chore | Kid + Parents | No                                              | Yes - Clears parent claim notifications |
| **Chore Overdue**     | Chore past due date              | Kid + Parents | Kids: Claim Now / Parents: Complete/Skip/Remind | Yes - On claimed/approved               |
| **Chore Due Soon**    | Chore due within reminder window | Kid           | Yes - Claim Now                                 | Yes - On claimed/approved               |

> **Note**: Chore Claimed notifications use aggregation. When multiple chores are pending approval, parents see a consolidated notification showing the total count and most recent chore details.

### Reward Notifications

| Event                  | Trigger                           | Recipients | Actionable                      | Auto-Clear                      |
| ---------------------- | --------------------------------- | ---------- | ------------------------------- | ------------------------------- |
| **Reward Claimed**     | Kid spends points on reward       | Parents    | Yes - Approve/Disapprove/Remind | Yes - On any approve/disapprove |
| **Reward Approved**    | Parent approves reward redemption | Kid        | No                              | No                              |
| **Reward Disapproved** | Parent disapproves reward claim   | Kid        | No                              | No                              |

### Gamification Notifications

| Event                     | Trigger                                  | Recipients    | Actionable | Auto-Clear |
| ------------------------- | ---------------------------------------- | ------------- | ---------- | ---------- |
| **Badge Earned**          | Kid completes badge requirements         | Kid + Parents | No         | No         |
| **Penalty Applied**       | Parent deducts points via penalty button | Kid           | No         | No         |
| **Bonus Applied**         | Parent awards points via bonus button    | Kid           | No         | No         |
| **Achievement Completed** | Kid completes achievement milestones     | Kid + Parents | No         | No         |
| **Challenge Completed**   | Kid finishes challenge goals             | Kid + Parents | No         | No         |

### Reminder Notifications

| Event                        | Trigger                                  | Recipients | Actionable                      | Auto-Clear                      |
| ---------------------------- | ---------------------------------------- | ---------- | ------------------------------- | ------------------------------- |
| **Chore Reminder (30 min)**  | Parent presses "Remind in 30 min" button | Parents    | Yes - Approve/Disapprove/Remind | Yes - On any approve/disapprove |
| **Reward Reminder (30 min)** | Parent presses "Remind in 30 min" button | Parents    | Yes - Approve/Disapprove/Remind | Yes - On any approve/disapprove |

---

## Actionable Notifications

Notifications marked as **Actionable** include buttons that parents can press directly from the notification:

- **Approve** - Marks chore/reward as approved and awards/deducts points
- **Disapprove** - Rejects the claim and resets the chore or refunds points
- **Complete** - Directly approves an overdue chore for a kid (no claim step needed)
- **Skip** - Resets an overdue chore to pending and reschedules to next due date
- **Remind in 30 min** - Schedules a follow-up reminder notification

These action buttons allow parents to manage approvals and overdue chores without opening Home Assistant.

### Overdue & Due-Soon Notifications

**Overdue** notifications for **kids** include a **"Claim Now"** action button, allowing kids to claim the chore directly from the notification.

**Overdue** notifications for **parents** include **three action buttons**:

- **Complete** - Directly claims and approves the chore for that kid, awarding points.
  - For INDEPENDENT chores: Only approves for that kid
  - For SHARED chores: Only approves for that kid, remaining shared logic and requiremens for other still in effect.
- **Skip** - Reschedules then overdue chore to the next due date, no points or completions awarded
  - For INDEPENDENT chores: Only resets/reschedules for that specific kid
  - For SHARED chores: Resets state for all assigned kids and reschedules chore-level
- **Remind** - Schedules a follow-up reminder notification in 30 minutes

**Why Complete instead of Approve?** Parents can mark overdue chores complete directly from the notification, streamlining the workflow when kids forget to claim chores. The kid still receives approval notification and points.

**Due-Soon** notifications are informational only for both kids and parents.

---

## Notification Replacement System (Smart Tags)

Notifications use a **smart tagging system** to prevent notification spam. When a new notification is sent with the same tag, it **replaces** the previous notification instead of stacking.

### How Tags Work

Each notification is tagged with a unique identifier combining the config entry ID, entity type, entity ID, and kid ID:

**Multi-Instance Support**: The config entry ID is included as the first identifier to ensure notifications from different KidsChores integrations don't interfere with each other. Each identifier is truncated to 8 characters to stay within mobile notification tag limits.

| Notification Type   | Tag Pattern                                          | Example                                    |
| ------------------- | ---------------------------------------------------- | ------------------------------------------ |
| **Chore Approval**  | `kidschores-status-{entry_id}-{chore_id}-{kid_id}`  | `kidschores-status-abc12345-def67890-ghi01234` |
| **Reward Approval** | `kidschores-rewards-{entry_id}-{reward_id}-{kid_id}` | `kidschores-rewards-abc12345-xyz78901-ghi01234` |
| **Overdue Chores**  | `kidschores-overdue-{entry_id}-{chore_id}-{kid_id}` | `kidschores-overdue-abc12345-def67890-ghi01234` |
| **Due Soon Chores** | `kidschores-due_window-{entry_id}-{chore_id}-{kid_id}` | `kidschores-due_window-abc12345-def67890-ghi01234` |
| **System Alerts**   | `kidschores-system-{entry_id}-{kid_id}`             | `kidschores-system-abc12345-ghi01234`      |

### Example: Multiple Chore Notifications

When Zoë claims multiple chores, **each notification remains independent**:

1. Zoë claims "Make Bed" (chore1) → Tag: `kidschores-status-entry123-chore1ab-zoe12345`
2. Zoë claims "Feed Dog" (chore2) → Tag: `kidschores-status-entry123-chore2cd-zoe12345`

**Result**: Parents see **both notifications** because each chore has a unique tag.

### Reminder Notifications

When parents press "Remind in 30 min":

- A new notification is scheduled with the **same tag** as the original chore
- After 30 minutes, the reminder **replaces** only that specific chore's notification
- Other chore notifications remain untouched

### Automatic Notification Clearing

The integration automatically clears certain notifications from mobile devices to prevent stale action buttons and notification spam.

**Approval/Disapproval Clearing** (Multi-Parent Support):

- When **any parent** approves or disapproves a chore/reward (via **notification button OR dashboard**), the integration sends a `clear_notification` message to **all parent devices**
- This removes the original "Chore/Reward Claimed" notification with action buttons from all parents
- **Example**: Kid claims chore → Both parents notified → Parent 1 approves via notification button → Notification cleared from both parent devices
- **Why**: Prevents Parent 2 from seeing stale action buttons for already-processed claims

**Claim/Approval Path** (Due Soon notifications):

- When a kid **claims** a "Chore Due Soon" notification, it's automatically replaced by "Chore Claimed" sent to parents
- When a chore is **approved**, the "Chore Claimed" notification is cleared from all parent devices

**Which Notifications Are Auto-Cleared**:

- ✅ **Chore Claimed** - Cleared when any parent approves/disapproves (any path)
- ✅ **Reward Claimed** - Cleared when any parent approves/disapproves (any path)
- ✅ **Chore Overdue (Kids)** - Cleared when kid claims chore OR parent approves
- ✅ **Chore Due Soon (Kids)** - Cleared when kid claims chore OR parent approves
- ✅ **Chore/Reward Reminder (30 min)** - Cleared when any parent approves/disapproves
- ✅ **Chore Disapproved** - Auto-clears original parent claim notifications
- ❌ **All other notifications** - Remain until dismissed by user

### Enhanced Auto-Clearing for Kids (v0.5.0+)

The notification system now provides **comprehensive auto-clearing for kid notifications**:

**Chore State Transitions**:

- When a kid **claims** an overdue chore → Overdue notification is cleared from their device
- When a kid **claims** a due-soon chore → Due-soon notification is cleared from their device
- When a parent **approves** any chore → Both overdue AND due-soon notifications cleared from kid's device
- When a parent **disapproves** a chore → Kid receives disapproval notification, parent claim notifications are cleared

**Why This Matters**: Kids no longer see stale "Chore Overdue" or "Claim Now" notifications after they've taken action. This prevents confusion and duplicate claims.

### Approval Aggregation (Chores Only)

When a kid has **multiple pending chores** waiting for approval, the integration uses **smart aggregation** to reduce notification clutter for parents:

**How It Works**:

1. Kid claims multiple chores → Each claim generates individual notifications to parents
2. Parent approves one chore → Old notification is **cleared** and **replaced** with an updated aggregated notification:
   - Shows: "[Kid] has **N pending** chores. Latest: [Chore Name] (X points)"
   - Includes: Action buttons for the **most recent** pending chore
3. Parent continues approving → Notification updates with new count and latest chore details
4. Last chore approved → No replacement notification sent (all approvals complete)

**Rewards**: Do **not** use aggregation. Each reward approval sends independent notifications and clears the original claim notification.

**Why This Matters**: Parents with multiple kids/chores see consolidated status updates instead of a growing list of individual notifications.

---

## Enabling & Disabling Notifications

### Per-Kid Notification Services

Each kid and parent can have their own notification service configured:

1. Go to **Integration → Configure → Manage Kid/Parent**
2. Edit kid or parent profile
3. Set **Notification Service** field to the HA Companion service (e.g., `notify.mobile_app_phone`)
4. Leave blank to disable notifications for that person

**Note**: A parent with no notification service configured will not receive chore approval requests or aggregated notifications.

### Per-Chore Reminder Control

Each chore has an individual notification setting:

1. Go to **Integration → Configure → Manage Chore**
2. Edit chore
3. Toggle **Send Reminders** setting:
   - **ON** (default) - Kid receives due-soon reminders
   - **OFF** - Kid does not receive reminders for this chore

This allows you to silence reminders for routine chores while keeping them for important ones.

---

## Language & Translation System

Notifications are sent in **each recipient's preferred language**, not the system language. The integration uses a custom translation architecture that supports:

- **Per-kid dashboard language** - Each kid can have their own language preference
- **Per-parent language** - Each parent can have their own language preference
- **Automatic fallback** - If a translation is missing, English is used

### How Language Selection Works

The integration maintains separate translation files for each language:

- `translations_custom/en_notifications.json` - English notification templates
- `translations_custom/es_notifications.json` - Spanish notification templates
- `translations_custom/nl_notifications.json` - Dutch notification templates
- _(Additional languages supported)_

**Key Features**:

- Parents and kids can use **different languages** - a Spanish-speaking parent can approve chores for an English-speaking kid
- Notification content (title, message, action buttons) are all translated
- Translation sensor entities (`sensor.kc_ui_dashboard_lang_{code}`) provide localized strings

For complete details on the translation architecture, see [ARCHITECTURE.md - Translation Architecture](https%3A//github.com/ad-ha/kidschores-ha/blob/main/docs/ARCHITECTURE.md#translation-architecture).

---

## Mobile App Setup

To receive notifications, you must have the **Home Assistant Companion App** installed:

### iOS Setup

1. Install [Home Assistant Companion](https%3A//apps.apple.com/app/home-assistant/id1099568401) from App Store
2. Log in to your Home Assistant instance
3. Enable notifications when prompted
4. Note your device's notification service name (e.g., `notify.mobile_app_iphone`)

### Android Setup

1. Install [Home Assistant Companion](https%3A//play.google.com/store/apps/details?id=io.homeassistant.companion.android) from Google Play
2. Log in to your Home Assistant instance
3. Enable notifications when prompted
4. Note your device's notification service name (e.g., `notify.mobile_app_phone`)

### Finding Your Service Name

1. Go to **Developer Tools → Services**
2. Search for services starting with `notify.mobile_app_`
3. Use this service name in kid/parent profiles

---

## Troubleshooting

### Not Receiving Notifications

**Check these settings:**

1. **Profile Level**: Kid/Parent has valid notification service configured?
2. **Mobile App**: Companion app installed and logged in?
3. **App Permissions**: Notification permissions granted to HA Companion app?
4. **Chore Level**: (For reminders) Chore has "Send Reminders" enabled?

### Notifications in Wrong Language

- Check kid/parent profile language setting
- Verify translation file exists for selected language
- Missing translations automatically fall back to English

### Action Buttons Not Working

- Ensure you're using Home Assistant Companion app (not browser notifications)
- Action buttons require HA Companion app v2021.6.0 or later
- Check Home Assistant logs for errors when pressing buttons

### Testing Notifications

Test notifications by:

1. Having a kid claim a chore (parents should receive approval request)
2. Having a parent apply a bonus (kid should receive points notification)
3. Checking Home Assistant logs: `custom_components.kidschores.managers.notification_manager`

---

## Technical Reference

- **Implementation**: [`managers/notification_manager.py`](https%3A//github.com/ad-ha/kidschores-ha/blob/main/custom_components/kidschores/managers/notification_manager.py)
- **Action Handler**: [`notification_action_handler.py`](https%3A//github.com/ad-ha/kidschores-ha/blob/main/custom_components/kidschores/notification_action_handler.py)
- **Translation System**: See [ARCHITECTURE.md - Translation Architecture](https%3A//github.com/ad-ha/kidschores-ha/blob/main/docs/ARCHITECTURE.md#translation-architecture)
- **All 17 Events Documented**: See [NOTIFICATION_REFACTOR_IN-PROCESS.md](https%3A//github.com/ad-ha/kidschores-ha/blob/main/docs/in-process/NOTIFICATION_REFACTOR_IN-PROCESS.md#notification-event-reference)

---

**Last Updated**: January 2026 (v0.5.0)
