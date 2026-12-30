import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetClassification: Hashable, Sendable, JSON.Coded {
        public var classifications: [String: [String]]
        @Named("issueType")
        public var issueType: String?
        @Named("projectKeyOrId")
        public var projectKeyOrId: String?

        public init(classifications: [String: [String]], issueType: String? = nil, projectKeyOrId: String? = nil) {
            self.classifications = classifications
            self.issueType = issueType
            self.projectKeyOrId = projectKeyOrId
        }
    }
}
