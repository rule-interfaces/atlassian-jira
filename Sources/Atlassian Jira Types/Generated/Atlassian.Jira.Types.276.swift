public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScreenScheme: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var id: Int64?
        @Named("issueTypeScreenSchemes")
        public var issueTypeScreenSchemes: Atlassian.Jira.IssueTypeScreenSchemePage?
        public var name: String?
        public var screens: Atlassian.Jira.ScreenTypes?

        public init(
            description: String? = nil,
            id: Int64? = nil,
            issueTypeScreenSchemes: Atlassian.Jira.IssueTypeScreenSchemePage? = nil,
            name: String? = nil,
            screens: Atlassian.Jira.ScreenTypes? = nil
        ) {
            self.description = description
            self.id = id
            self.issueTypeScreenSchemes = issueTypeScreenSchemes
            self.name = name
            self.screens = screens
        }
    }
}
