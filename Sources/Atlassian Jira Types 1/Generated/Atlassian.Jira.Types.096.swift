import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTemplateOptions: Hashable, Sendable, JSON.Coded {
        @Named("enableScreenDelegatedAdminSupport")
        public var enableScreenDelegatedAdminSupport: Bool?
        @Named("enableWorkflowDelegatedAdminSupport")
        public var enableWorkflowDelegatedAdminSupport: Bool?

        public init(enableScreenDelegatedAdminSupport: Bool? = nil, enableWorkflowDelegatedAdminSupport: Bool? = nil) {
            self.enableScreenDelegatedAdminSupport = enableScreenDelegatedAdminSupport
            self.enableWorkflowDelegatedAdminSupport = enableWorkflowDelegatedAdminSupport
        }
    }
}
