public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AvailableDashboardGadgetsResponse: Hashable, Sendable, JSON.Coded {
        public var gadgets: [Atlassian.Jira.AvailableDashboardGadget]

        public init(gadgets: [Atlassian.Jira.AvailableDashboardGadget]) {
            self.gadgets = gadgets
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardGadgetPosition: Hashable, Sendable, JSON.Coded {
        public var column: Int32
        public var row: Int32

        public init(column: Int32, row: Int32) {
            self.column = column
            self.row = row
        }
    }
}
