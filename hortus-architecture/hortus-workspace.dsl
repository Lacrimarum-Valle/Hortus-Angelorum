workspace "Hortus Angelorum" "C4 Level 2 (Container) with Notion Platform + Local/Web zones" {

  model {
    user = person "User" "Operator"

    // System of interest
    hortus = softwareSystem "Hortus Angelorum" "Personal digital ecosystem"

    // Containers (inside Hortus)
    hiveos = container hortus "HiveOS" "Production operations (Tasks/Projects/Finance/SOPs)" "Notion (Workspace)"
    opslab = container hortus "Operations Lab" "Experimental schemas & workflow prototypes" "Notion (Workspace)"

    // External systems / environment
    devices = softwareSystem "Local Devices" "Mac / iPhone / Watch / etc."
    notion = softwareSystem "Notion Platform" "Hosting + database engine for Notion workspaces"
    chatgpt = softwareSystem "ChatGPT" "AI analysis & structuring (manual copy-paste)"
    notionai = softwareSystem "Notion AI" "In-workspace AI assistance"
    cloud = softwareSystem "Cloud Storage" "Optional sync / exports"

    // Relationships
    user -> devices "Uses"
    devices -> hiveos "Accesses (Web)"
    devices -> opslab "Accesses (Web)"

    chatgpt -> hiveos "Advises"
    chatgpt -> opslab "Advises"
    notionai -> hiveos "Assists"
    notionai -> opslab "Assists"

    hiveos -> notion "Hosted on"
    opslab -> notion "Hosted on"

    hiveos <-> cloud "Syncs (optional)"
  }

  views {
    container hortus "Hortus_Containers" "C4 L2 — Containers" {
      include *
      autolayout lr
    }

    theme default
  }
}
