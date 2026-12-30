import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueTypesWorkflowMapping: Hashable, Sendable, JSON.Coded {
        @Named("defaultMapping")
        public var defaultMapping: Bool?
        @Named("issueTypes")
        public var issueTypes: [String]?
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?
        public var workflow: String?

        public init(defaultMapping: Bool? = nil, issueTypes: [String]? = nil, updateDraftIfNeeded: Bool? = nil, workflow: String? = nil) {
            self.defaultMapping = defaultMapping
            self.issueTypes = issueTypes
            self.updateDraftIfNeeded = updateDraftIfNeeded
            self.workflow = workflow
        }
    }
}
