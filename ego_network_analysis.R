# ============================================================
# Personal Ego-Network Prominence Analysis
# Network: Company Organizational Hierarchy
# ============================================================

library(tidyverse)
library(statnet)
library(RColorBrewer)

# ============================================================
# STEP 1 — Edge List
# Nodes: Board, Advisors, Sales, Marketing, Operations,
#         Finance, HR, SUMGrowth, SUMSpot, SUMDev,
#         GrowthT1–5, SUMCreative, SUMInsights, SUMAds, SUMStrategy
# Ties: hierarchical reporting + regular peer collaboration
# ============================================================

edges <- tribble(
  ~PersonA,      ~PersonB,
  # Board-level ties
  "Board",       "Advisors",
  "Board",       "Sales",
  "Board",       "Marketing",
  "Board",       "Operations",
  "Board",       "Finance",
  "Board",       "HR",
  # Operations sub-units
  "Operations",  "SUMGrowth",
  "Operations",  "SUMSpot",
  "Operations",  "SUMDev",
  # SUMGrowth sub-units
  "SUMGrowth",   "GrowthT1",
  "SUMGrowth",   "GrowthT2",
  "SUMGrowth",   "GrowthT3",
  "SUMGrowth",   "GrowthT4",
  "SUMGrowth",   "GrowthT5",
  "SUMGrowth",   "SUMCreative",
  "SUMGrowth",   "SUMInsights",
  "SUMGrowth",   "SUMAds",
  "SUMGrowth",   "SUMStrategy",
  # Peer-level collaboration ties
  "Sales",       "Marketing",
  "Sales",       "Finance",
  "Marketing",   "Operations",
  "Finance",     "HR",
  "HR",          "Operations",
  "SUMSpot",     "SUMDev",
  # Growth teams x sub-agencies
  "GrowthT1",    "SUMCreative",
  "GrowthT2",    "SUMInsights",
  "GrowthT3",    "SUMAds",
  "GrowthT4",    "SUMStrategy"
)

# ============================================================
# STEP 2 — Convert to Network Object
# ============================================================

net <- network(edges, matrix.type = "edgelist", directed = FALSE)
net

# ============================================================
# STEP 3 — Visualize the Network
# ============================================================

# Assign groups for coloring
node_names <- net %v% "vertex.names"

group <- case_when(
  node_names %in% c("Board", "Advisors")                              ~ "Executive",
  node_names %in% c("Sales", "Marketing", "Finance", "HR")           ~ "Department",
  node_names %in% c("Operations")                                     ~ "Operations",
  node_names %in% c("SUMGrowth", "SUMSpot", "SUMDev")                ~ "SUM Unit",
  node_names %in% c("GrowthT1","GrowthT2","GrowthT3",
                    "GrowthT4","GrowthT5")                            ~ "Growth Team",
  node_names %in% c("SUMCreative","SUMInsights",
                    "SUMAds","SUMStrategy")                           ~ "SUM Agency"
)

group_factor <- as.factor(group)
mypal <- brewer.pal(6, "Dark2")

deg <- degree(net, gmode = "graph")

set.seed(42)
gplot(net,
      gmode       = "graph",
      mode        = "fruchtermanreingold",
      displaylabels = TRUE,
      vertex.cex  = log(deg + 1) + 0.8,
      vertex.col  = mypal[group_factor],
      label.pos   = 1,
      label.cex   = 0.9,
      main        = "Company Ego-Network — Degree Centrality")

legend("topright",
       legend  = levels(group_factor),
       col     = mypal,
       pch     = 19,
       pt.cex  = 2,
       title   = "Unit Type",
       cex     = 0.8)

# ============================================================
# STEP 4 — Compute Prominence Measures
# ============================================================

cls <- closeness(net, gmode = "graph")
bet <- betweenness(net, gmode = "graph")

centrality_table <- bind_cols(
  Node        = node_names,
  Degree      = deg,
  Closeness   = round(cls, 4),
  Betweenness = round(bet, 4)
)

cat("\n=== Degree Centrality (sorted) ===\n")
centrality_table |> arrange(desc(Degree)) |> print(n = Inf)

cat("\n=== Closeness Centrality (sorted) ===\n")
centrality_table |> arrange(desc(Closeness)) |> print(n = Inf)

cat("\n=== Betweenness Centrality (sorted) ===\n")
centrality_table |> arrange(desc(Betweenness)) |> print(n = Inf)

# ============================================================
# STEP 5 — Additional Visualizations
# ============================================================

# Closeness
set.seed(42)
gplot(net,
      gmode       = "graph",
      mode        = "fruchtermanreingold",
      displaylabels = TRUE,
      vertex.cex  = cls * 4,
      vertex.col  = mypal[group_factor],
      label.pos   = 1,
      label.cex   = 0.9,
      main        = "Company Ego-Network — Closeness Centrality")

legend("topright",
       legend  = levels(group_factor),
       col     = mypal,
       pch     = 19,
       pt.cex  = 2,
       title   = "Unit Type",
       cex     = 0.8)

# Betweenness (log-transform to handle skew)
set.seed(42)
gplot(net,
      gmode       = "graph",
      mode        = "fruchtermanreingold",
      displaylabels = TRUE,
      vertex.cex  = log(bet + 1) + 0.5,
      vertex.col  = mypal[group_factor],
      label.pos   = 1,
      label.cex   = 0.9,
      main        = "Company Ego-Network — Betweenness Centrality")

legend("topright",
       legend  = levels(group_factor),
       col     = mypal,
       pch     = 19,
       pt.cex  = 2,
       title   = "Unit Type",
       cex     = 0.8)
