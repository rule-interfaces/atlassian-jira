import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowOperations: Hashable, Sendable, JSON.Coded {
        @Named("canDelete")
        public var canDelete: Bool
        @Named("canEdit")
        public var canEdit: Bool

        public init(canDelete: Bool, canEdit: Bool) {
            self.canDelete = canDelete
            self.canEdit = canEdit
        }
    }
}
