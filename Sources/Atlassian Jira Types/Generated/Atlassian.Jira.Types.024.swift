public import Atlassian_Jira_Types_1
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardGadgetResponse: Hashable, Sendable, JSON.Coded {
        public var gadgets: [Atlassian.Jira.DashboardGadget]

        public init(gadgets: [Atlassian.Jira.DashboardGadget]) {
            self.gadgets = gadgets
        }
    }
}
