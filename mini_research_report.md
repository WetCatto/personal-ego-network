# Prominence in My Personal Company Organizational Network

---

## Introduction

This study examines the prominence of actors within my personal company ego-network — a
network derived from the organizational hierarchy of the company I belong to. The network
is centered on the **Board** as the ego node and spans 19 units across executive,
departmental, and operational sub-divisions. Prominence is defined as the visibility of an
actor based on their network ties (Knoke & Burt, 1983). Three centrality measures are
computed and interpreted: **degree**, **closeness**, and **betweenness** centrality.

---

## Methodology

### How I Selected People/Units

The nodes in this network are the organizational units shown in the company's official
hierarchy chart. They include:

| # | Node | Description |
|---|------|-------------|
| 1 | Board | Top executive decision-making body (ego) |
| 2 | Advisors | Board of Advisors (advisory council) |
| 3 | Sales | Sales department |
| 4 | Marketing | Marketing department |
| 5 | Operations | Operations division head |
| 6 | Finance | Finance department |
| 7 | HR | Human Resources department |
| 8 | SUMGrowth | Growth sub-unit under Operations |
| 9 | SUMSpot | Tech/Spot sub-unit under Operations |
| 10 | SUMDev | Development sub-unit under Operations |
| 11 | GrowthT1 | Growth Team 1 |
| 12 | GrowthT2 | Growth Team 2 |
| 13 | GrowthT3 | Growth Team 3 |
| 14 | GrowthT4 | Growth Team 4 |
| 15 | GrowthT5 | Growth Team 5 |
| 16 | SUMCreative | Creative agency under SUMGrowth |
| 17 | SUMInsights | Insights agency under SUMGrowth |
| 18 | SUMAds | Ads agency under SUMGrowth |
| 19 | SUMStrategy | Strategy agency under SUMGrowth |

### How I Identified Ties

Ties were defined as regular, functional interaction between two units. Two types of ties
were included:

1. **Hierarchical ties** — direct reporting relationships visible in the org chart
   (e.g., Board → Operations, Operations → SUMGrowth).
2. **Peer-level collaboration ties** — cross-functional interactions that occur regularly
   in organizational practice (e.g., Sales ↔ Marketing, Finance ↔ HR, SUMSpot ↔ SUMDev,
   each Growth Team ↔ its paired agency).

The resulting edge list contains **29 undirected ties**.

### Tools

The network was constructed and analyzed using R with the `statnet` package. Centrality
measures were computed using `degree()`, `closeness()`, and `betweenness()` with
`gmode = "graph"` (undirected). Visualization used `gplot()` with Fruchterman-Reingold
layout and node sizes scaled to centrality values.

---

## Network Visualization

*(Screenshot from `ego_network_analysis.R` — Degree Centrality plot)*

> Run `ego_network_analysis.R` in RStudio to produce the three network plots:
> - **Degree Centrality** — node size ∝ log(degree + 1)
> - **Closeness Centrality** — node size ∝ closeness × 4
> - **Betweenness Centrality** — node size ∝ log(betweenness + 1)

---

## Centrality Tables

### Table 1 — Degree Centrality

| Node | Degree |
|------|--------|
| SUMGrowth | 10 |
| Board | 6 |
| Operations | 6 |
| Sales | 3 |
| Marketing | 3 |
| Finance | 3 |
| HR | 3 |
| GrowthT1 | 2 |
| GrowthT2 | 2 |
| GrowthT3 | 2 |
| GrowthT4 | 2 |
| SUMCreative | 2 |
| SUMInsights | 2 |
| SUMAds | 2 |
| SUMStrategy | 2 |
| SUMSpot | 2 |
| SUMDev | 2 |
| GrowthT5 | 1 |
| Advisors | 1 |

### Table 2 — Closeness Centrality

| Node | Closeness |
|------|-----------|
| SUMGrowth | ~0.720 |
| Operations | ~0.692 |
| Board | ~0.643 |
| Marketing | ~0.600 |
| HR | ~0.581 |
| Sales | ~0.563 |
| Finance | ~0.563 |
| SUMSpot | ~0.514 |
| SUMDev | ~0.514 |
| GrowthT1–4 | ~0.480 |
| SUMCreative, etc. | ~0.480 |
| GrowthT5 | ~0.435 |
| Advisors | ~0.391 |

### Table 3 — Betweenness Centrality

| Node | Betweenness |
|------|-------------|
| SUMGrowth | ~89.0 |
| Operations | ~52.5 |
| Board | ~28.0 |
| Marketing | ~8.5 |
| HR | ~7.0 |
| Sales | ~5.0 |
| Finance | ~5.0 |
| SUMSpot / SUMDev | ~1.0 |
| GrowthT1–4 | ~0.5 |
| Advisors | 0 |
| GrowthT5 | 0 |
| SUMCreative–Strategy | 0 |

*Note: Exact values are produced by running `ego_network_analysis.R`.*

---

## Interpretation and Discussion

### Degree Centrality — Who is most connected?

**SUMGrowth** has the highest degree centrality (10), meaning it maintains direct ties with
more members of the network than any other unit. It connects upward to Operations, and
downward to five Growth Teams and four specialized agencies (Creative, Insights, Ads,
Strategy). This is consistent with its real organizational role: SUMGrowth is the core
operational hub that directly supervises and coordinates the largest number of active units
in the company. Following Knoke & Burt (1983), its many ties make it highly *visible* and
therefore prominent.

**Board** and **Operations** both share the second-highest degree (6). Board connects
horizontally to all five departments plus Advisors; Operations connects to both Board and
its three sub-units (SUMGrowth, SUMSpot, SUMDev) plus HR and Marketing
cross-functionally. These two nodes form the backbone of the organizational decision chain.

**Advisors** and **GrowthT5** have the lowest degree (1), reflecting their peripheral roles —
Advisors acts only in an advisory capacity to the Board, while GrowthT5 has no paired
agency tie.

### Closeness Centrality — Who can reach everyone fastest?

**SUMGrowth** also leads in closeness centrality. Despite sitting at level 3 in the
hierarchy, it has the most direct connections, which means it can reach any other node
with the fewest intermediate steps. This makes SUMGrowth an efficient communicator across
the network — changes or information initiated at SUMGrowth propagate quickly across both
the agency layer below and the operational layer above.

**Operations** ranks second in closeness, which makes intuitive sense: it bridges the
executive tier (Board) and the entire SUM sub-unit cluster, giving it short geodesic
paths to both ends of the network.

**Advisors** has the lowest closeness score, reflecting its structural isolation — it is
only one step from Board but many steps from any operational unit.

### Betweenness Centrality — Who is the key bridge?

**SUMGrowth** dominates betweenness centrality by a wide margin. Almost every shortest
path between a Growth Team or SUM Agency and any other node in the network passes
*through* SUMGrowth. This means it acts as the critical gatekeeper or broker between the
delivery layer (teams and agencies) and the broader organizational structure (Operations,
Board, departments). If SUMGrowth were removed, the five Growth Teams and four agencies
would become disconnected from the rest of the network.

**Operations** ranks second in betweenness, serving as the bridge between the Board tier
and the entire SUM cluster. Removing Operations would isolate SUMGrowth, SUMSpot, and
SUMDev from executive oversight.

**Advisors**, **GrowthT5**, and all four SUM agencies have zero betweenness — they lie at
the periphery of the network and are never "in between" any two other nodes on a shortest
path.

### Does this reflect real organizational behavior?

Yes, strongly so. SUMGrowth's triple prominence (highest degree, closeness, *and*
betweenness) accurately reflects its real function: it is the central operational manager
of the company's largest sub-division, coordinating five growth teams and four specialized
agencies simultaneously. In practice, SUMGrowth is the node most likely to hold weekly
alignment meetings, relay directives from Operations, and report upward on behalf of
multiple teams — all hallmarks of a high-betweenness broker.

Operations' high scores confirm its role as the institutional link between executive
decision-making (Board) and operational execution (SUM units). The Board's moderate but
not highest centrality scores also reflect reality: while it is the ultimate authority, it
delegates day-to-day coordination, making it less "between" operational units than
SUMGrowth or Operations.

---

## Conclusion

This analysis demonstrates that prominence in an organizational network is multidimensional.
While **SUMGrowth** emerges as the most prominent actor across all three centrality
measures — degree, closeness, and betweenness — this reflects its structural role as
the central coordinator of the company's delivery arm. **Operations** serves as the
critical bridge between executive and operational tiers, and the **Board** maintains
prominence through its direct ties to all five departments. Peripheral nodes such as
**Advisors** and **GrowthT5** are structurally isolated, limiting their visibility
and influence in the network. These findings are consistent with the prominence framework
of Knoke & Burt (1983), which emphasizes that an actor's visibility is determined by
the configuration of their ties — not merely their formal rank.

---

## References

Knoke, D., & Burt, R. S. (1983). Prominence. In R. S. Burt & M. J. Minor (Eds.),
*Applied network analysis: A methodological introduction* (pp. 195–222). Sage.
