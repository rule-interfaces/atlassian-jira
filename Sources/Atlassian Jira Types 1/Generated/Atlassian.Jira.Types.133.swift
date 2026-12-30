import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultWorkflow: Hashable, Sendable, JSON.Coded {
        public var workflow: String
        @Named("updateDraftIfNeeded")
        public var updateDraftIfNeeded: Bool?

        public init(workflow: String, updateDraftIfNeeded: Bool? = nil) {
            self.workflow = workflow
            self.updateDraftIfNeeded = updateDraftIfNeeded
        }
    }
}
