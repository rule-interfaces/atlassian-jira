public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldCapabilityPayload: Hashable, Sendable, JSON.Coded {
        @Named("customFieldDefinitions")
        public var customFieldDefinitions: [Atlassian.Jira.CustomFieldPayload?]?
        @Named("fieldLayoutScheme")
        public var fieldLayoutScheme: Atlassian.Jira.FieldLayoutSchemePayload?
        @Named("fieldLayouts")
        public var fieldLayouts: [Atlassian.Jira.FieldLayoutPayload?]?
        @Named("fieldScheme")
        public var fieldScheme: Atlassian.Jira.FieldSchemePayload?
        @Named("issueLayouts")
        public var issueLayouts: [Atlassian.Jira.IssueLayoutPayload?]?
        @Named("issueTypeScreenScheme")
        public var issueTypeScreenScheme: Atlassian.Jira.IssueTypeScreenSchemePayload?
        @Named("screenScheme")
        public var screenScheme: [Atlassian.Jira.ScreenSchemePayload?]?
        public var screens: [Atlassian.Jira.ScreenPayload?]?

        public init(
            customFieldDefinitions: [Atlassian.Jira.CustomFieldPayload?]? = nil,
            fieldLayoutScheme: Atlassian.Jira.FieldLayoutSchemePayload? = nil,
            fieldLayouts: [Atlassian.Jira.FieldLayoutPayload?]? = nil,
            fieldScheme: Atlassian.Jira.FieldSchemePayload? = nil,
            issueLayouts: [Atlassian.Jira.IssueLayoutPayload?]? = nil,
            issueTypeScreenScheme: Atlassian.Jira.IssueTypeScreenSchemePayload? = nil,
            screenScheme: [Atlassian.Jira.ScreenSchemePayload?]? = nil,
            screens: [Atlassian.Jira.ScreenPayload?]? = nil
        ) {
            self.customFieldDefinitions = customFieldDefinitions
            self.fieldLayoutScheme = fieldLayoutScheme
            self.fieldLayouts = fieldLayouts
            self.fieldScheme = fieldScheme
            self.issueLayouts = issueLayouts
            self.issueTypeScreenScheme = issueTypeScreenScheme
            self.screenScheme = screenScheme
            self.screens = screens
        }
    }
}
