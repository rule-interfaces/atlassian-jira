public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusMappingDTO: Hashable, Sendable, JSON.Coded {
        @Named("issueTypeId")
        public var issueTypeId: String
        @Named("projectId")
        public var projectId: String
        @Named("statusMigrations")
        public var statusMigrations: [Atlassian.Jira.StatusMigration]
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(issueTypeId: String, projectId: String, statusMigrations: [Atlassian.Jira.StatusMigration], additional: [String: JSON] = [:]) {
            self.issueTypeId = issueTypeId
            self.projectId = projectId
            self.statusMigrations = statusMigrations
            self.additional = additional
        }
    }
}
