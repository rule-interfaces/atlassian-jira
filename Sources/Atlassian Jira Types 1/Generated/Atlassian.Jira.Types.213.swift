import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldConfigurationSchemeProjects: Hashable, Sendable, JSON.Coded {
        @Named("projectIds")
        public var projectIds: [String]
        @Named("fieldConfigurationScheme")
        public var fieldConfigurationScheme: Atlassian.Jira.FieldConfigurationScheme?

        public init(projectIds: [String], fieldConfigurationScheme: Atlassian.Jira.FieldConfigurationScheme? = nil) {
            self.projectIds = projectIds
            self.fieldConfigurationScheme = fieldConfigurationScheme
        }
    }
}
