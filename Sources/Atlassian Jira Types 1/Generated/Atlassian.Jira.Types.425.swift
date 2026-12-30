import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CardLayout: Hashable, Sendable, JSON.Coded {
        @Named("showDaysInColumn")
        public var showDaysInColumn: Bool?

        public init(showDaysInColumn: Bool? = nil) {
            self.showDaysInColumn = showDaysInColumn
        }
    }
}
