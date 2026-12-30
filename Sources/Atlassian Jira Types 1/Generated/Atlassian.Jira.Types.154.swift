public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetStatus: Hashable, Sendable, JSON.Coded {
        public var statuses: [String: [String]]

        public init(statuses: [String: [String]]) {
            self.statuses = statuses
        }
    }
}
