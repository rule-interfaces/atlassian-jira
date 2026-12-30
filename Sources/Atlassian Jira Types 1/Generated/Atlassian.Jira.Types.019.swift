import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetFieldAssociationParametersResponse: Hashable, Sendable, JSON.Coded {
        @Named("fieldId")
        public var fieldId: String
        public var parameters: Atlassian.Jira.FieldAssociationParameters?
        @Named("workTypeParameters")
        public var workTypeParameters: [Atlassian.Jira.WorkTypeParameters]?

        public init(fieldId: String, parameters: Atlassian.Jira.FieldAssociationParameters? = nil, workTypeParameters: [Atlassian.Jira.WorkTypeParameters]? = nil) {
            self.fieldId = fieldId
            self.parameters = parameters
            self.workTypeParameters = workTypeParameters
        }
    }
}
