# Dashboard Generation

The KidsChores integration includes an automated dashboard generator that creates fully-functional Lovelace dashboards with pre-configured views for kids and parents.

## Overview

Access the dashboard generator via **KidsChores Options → Manage Dashboard**.

**What it creates:**

- Individual tabs for each kid with their chores, rewards, and progress
- Optional admin tab with parent management tools
- Pre-configured cards using custom frontend components

## Prerequisites

**Required Custom Cards** (install via HACS → Frontend):

- **Mushroom Cards** - Modern, customizable card designs
- **Auto-Entities** - Automatic entity filtering and display
- **Mini Graph Card** - Compact charts for statistics

The integration will check for these cards before generation and warn if any are missing.

## Creating a Dashboard

1. Navigate to **Settings → Devices & Services → KidsChores → Configure**
2. Select **Manage Dashboard**
3. Choose **Create / Update Dashboard**
4. Configure options:
   - **Dashboard Name**: Appears in sidebar (default: "Chores")
   - **Dashboard Style**: Choose layout complexity
     - **Full**: All features (chores, rewards, bonuses, achievements, challenges, badges)
     - **Minimal**: Essential features only (chores, rewards)
     - **Compact**: Dense layout with key features
   - **Kids**: Select which kids get individual tabs
   - **Include Admin Tab**: Add parent management view
5. Click **Submit**

The dashboard will be created and appear in your Home Assistant sidebar.

## Dashboard Styles

### Minimal (Incomplete)

- Welcome card
- Chores list
- Rewards list
- **Best for**: Young kids, simple chore systems

### Full

- Welcome card with detailed stats
- Chores (all states, filtering)
- Rewards (claimable, claimed)
- Bonuses & Penalties
- Achievements & Challenges
- Badge showcase
- Statistics graphs
- **Best for**: Comprehensive chore systems, older kids

## Admin Dashboard

The optional admin tab provides parent management tools:

- Kid selector dropdown (switch between kids)
- Pending approvals (chores, rewards)
- Chore history viewer
- Shared chore management
- Quick actions (deposit/withdraw points, reset overdue)
- System notifications

**Performance tip**: The admin dashboard uses a system-level selector entity for efficient kid switching.

## Updating Dashboards

To update an existing dashboard:

1. Select **Create / Update Dashboard**
2. Use the same dashboard name
3. Enable **Force Rebuild** to overwrite existing
4. Submit

**Note**: Force rebuild will replace all customizations. Export your dashboard YAML first if you've made manual changes.

## Deleting Dashboards

1. Select **Manage Dashboard**
2. Choose **Delete Dashboards**
3. Select dashboard(s) to remove
4. Submit

## Troubleshooting

**Dashboard shows errors about missing cards:**

- Install required custom cards via HACS → Frontend
- Restart Home Assistant after installation
- Re-run dashboard generator

**Dashboard not appearing in sidebar:**

- Check that dashboard name doesn't conflict with existing dashboards
- Verify you have at least one kid selected
- Check Home Assistant logs for dashboard creation errors

**Admin tab not switching between kids:**

- Verify `select.system_kidschores_dashboard_kid_selector` entity exists
- Check entity is enabled in Settings → Devices & Services → KidsChores

## Related Topics

- [Dashboard Auto-Populating UI](Dashboard:-Auto-Populating-UI.md) - How dashboard cards fetch live data
- [Advanced: Dashboard Customization](Advanced:-Dashboard.md) - Manual dashboard editing
- [Sensors & Buttons](Sensors-&-Buttons.md) - Entity reference for dashboard usage
