import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowAssociationStatusMapping: Hashable, Sendable, JSON.Coded {
        @Named("newStatusId")
        public var newStatusId: String?
        @Named("oldStatusId")
        public var oldStatusId: String?

        public init(newStatusId: String? = nil, oldStatusId: String? = nil) {
            self.newStatusId = newStatusId
            self.oldStatusId = oldStatusId
        }
    }
}
