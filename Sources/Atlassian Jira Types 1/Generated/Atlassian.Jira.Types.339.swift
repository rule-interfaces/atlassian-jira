public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarningCollection: Hashable, Sendable, JSON.Coded {
        public var warnings: [String]?

        public init(warnings: [String]? = nil) {
            self.warnings = warnings
        }
    }
}
