public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrioritySchemeChangesWithoutMappings: Hashable, Sendable, JSON.Coded {
        public var ids: [Int64]

        public init(ids: [Int64]) {
            self.ids = ids
        }
    }
}
