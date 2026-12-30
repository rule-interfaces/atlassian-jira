public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SaveTemplateResponse: Hashable, Sendable, JSON.Coded {
        @Named("projectTemplateKey")
        public var projectTemplateKey: Atlassian.Jira.ProjectTemplateKey?

        public init(projectTemplateKey: Atlassian.Jira.ProjectTemplateKey? = nil) {
            self.projectTemplateKey = projectTemplateKey
        }
    }
}
