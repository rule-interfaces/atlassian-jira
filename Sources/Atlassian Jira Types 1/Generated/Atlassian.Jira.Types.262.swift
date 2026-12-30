import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectPermissions: Hashable, Sendable, JSON.Coded {
        @Named("canEdit")
        public var canEdit: Bool?

        public init(canEdit: Bool? = nil) {
            self.canEdit = canEdit
        }
    }
}
