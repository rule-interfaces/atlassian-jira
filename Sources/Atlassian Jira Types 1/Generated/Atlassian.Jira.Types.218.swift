import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        @Named("issueIsSubtask")
        public var issueIsSubtask: Atlassian.Jira.Error?
        @Named("issuesInArchivedProjects")
        public var issuesInArchivedProjects: Atlassian.Jira.Error?
        @Named("issuesInUnlicensedProjects")
        public var issuesInUnlicensedProjects: Atlassian.Jira.Error?
        @Named("issuesNotFound")
        public var issuesNotFound: Atlassian.Jira.Error?
        @Named("userDoesNotHavePermission")
        public var userDoesNotHavePermission: Atlassian.Jira.Error?

        public init(
            issueIsSubtask: Atlassian.Jira.Error? = nil,
            issuesInArchivedProjects: Atlassian.Jira.Error? = nil,
            issuesInUnlicensedProjects: Atlassian.Jira.Error? = nil,
            issuesNotFound: Atlassian.Jira.Error? = nil,
            userDoesNotHavePermission: Atlassian.Jira.Error? = nil
        ) {
            self.issueIsSubtask = issueIsSubtask
            self.issuesInArchivedProjects = issuesInArchivedProjects
            self.issuesInUnlicensedProjects = issuesInUnlicensedProjects
            self.issuesNotFound = issuesNotFound
            self.userDoesNotHavePermission = userDoesNotHavePermission
        }
    }
}
