public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFieldSchemeParametersRequest: Hashable, Sendable, JSON.Coded {
        public var parameters: Atlassian.Jira.FieldsSchemeItemParameter?
        @Named("schemeIds")
        public var schemeIds: [Int64]?
        @Named("workTypeParameters")
        public var workTypeParameters: [Atlassian.Jira.FieldsSchemeItemWorkTypeParameter]?

        public init(parameters: Atlassian.Jira.FieldsSchemeItemParameter? = nil, schemeIds: [Int64]? = nil, workTypeParameters: [Atlassian.Jira.FieldsSchemeItemWorkTypeParameter]? = nil) {
            self.parameters = parameters
            self.schemeIds = schemeIds
            self.workTypeParameters = workTypeParameters
        }
    }
}
