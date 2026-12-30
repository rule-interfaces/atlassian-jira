import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldAssociationSchemeFieldSearchResult: Hashable, Sendable, JSON.Coded {
        @Named("allowedOperations")
        public var allowedOperations: [String]?
        @Named("fieldId")
        public var fieldId: String?
        public var parameters: Atlassian.Jira.SearchResultFieldParameters?
        @Named("restrictedToWorkTypes")
        public var restrictedToWorkTypes: [String]?
        @Named("workTypeParameters")
        public var workTypeParameters: [Atlassian.Jira.SearchResultWorkTypeParameters]?

        public init(
            allowedOperations: [String]? = nil,
            fieldId: String? = nil,
            parameters: Atlassian.Jira.SearchResultFieldParameters? = nil,
            restrictedToWorkTypes: [String]? = nil,
            workTypeParameters: [Atlassian.Jira.SearchResultWorkTypeParameters]? = nil
        ) {
            self.allowedOperations = allowedOperations
            self.fieldId = fieldId
            self.parameters = parameters
            self.restrictedToWorkTypes = restrictedToWorkTypes
            self.workTypeParameters = workTypeParameters
        }
    }
}
