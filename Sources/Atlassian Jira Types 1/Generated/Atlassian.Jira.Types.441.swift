import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApprovalConfigurationPreview: Hashable, Sendable, JSON.Coded {
        public var active: String?
        @Named("transitionApproved")
        public var transitionApproved: String?
        @Named("transitionRejected")
        public var transitionRejected: String?

        public init(active: String? = nil, transitionApproved: String? = nil, transitionRejected: String? = nil) {
            self.active = active
            self.transitionApproved = transitionApproved
            self.transitionRejected = transitionRejected
        }
    }
}
