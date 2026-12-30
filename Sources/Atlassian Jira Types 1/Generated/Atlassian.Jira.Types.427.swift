import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoardColumnPayload: Hashable, Sendable, JSON.Coded {
        @Named("maximumIssueConstraint")
        public var maximumIssueConstraint: Int64?
        @Named("minimumIssueConstraint")
        public var minimumIssueConstraint: Int64?
        public var name: String?
        @Named("statusIds")
        public var statusIds: [String]?

        public init(maximumIssueConstraint: Int64? = nil, minimumIssueConstraint: Int64? = nil, name: String? = nil, statusIds: [String]? = nil) {
            self.maximumIssueConstraint = maximumIssueConstraint
            self.minimumIssueConstraint = minimumIssueConstraint
            self.name = name
            self.statusIds = statusIds
        }
    }
}
