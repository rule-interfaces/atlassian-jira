public import Atlassian_Jira_Types_1
import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIssueFields: Hashable, Sendable, JSON.Coded {
        @Named("cascadingSelectFields")
        public var cascadingSelectFields: [Atlassian.Jira.JiraCascadingSelectField]?
        @Named("clearableNumberFields")
        public var clearableNumberFields: [Atlassian.Jira.JiraNumberField]?
        @Named("colorFields")
        public var colorFields: [Atlassian.Jira.JiraColorField]?
        @Named("datePickerFields")
        public var datePickerFields: [Atlassian.Jira.JiraDateField]?
        @Named("dateTimePickerFields")
        public var dateTimePickerFields: [Atlassian.Jira.JiraDateTimeField]?
        @Named("issueType")
        public var issueType: Atlassian.Jira.JiraIssueTypeField?
        @Named("labelsFields")
        public var labelsFields: [Atlassian.Jira.JiraLabelsField]?
        @Named("multipleGroupPickerFields")
        public var multipleGroupPickerFields: [Atlassian.Jira.JiraMultipleGroupPickerField]?
        @Named("multipleSelectClearableUserPickerFields")
        public var multipleSelectClearableUserPickerFields: [Atlassian.Jira.JiraMultipleSelectUserPickerField]?
        @Named("multipleSelectFields")
        public var multipleSelectFields: [Atlassian.Jira.JiraMultipleSelectField]?
        @Named("multipleVersionPickerFields")
        public var multipleVersionPickerFields: [Atlassian.Jira.JiraMultipleVersionPickerField]?
        @Named("multiselectComponents")
        public var multiselectComponents: Atlassian.Jira.JiraMultiSelectComponentField?
        @Named("originalEstimateField")
        public var originalEstimateField: Atlassian.Jira.JiraDurationField?
        public var priority: Atlassian.Jira.JiraPriorityField?
        @Named("richTextFields")
        public var richTextFields: [Atlassian.Jira.JiraRichTextField]?
        @Named("singleGroupPickerFields")
        public var singleGroupPickerFields: [Atlassian.Jira.JiraSingleGroupPickerField]?
        @Named("singleLineTextFields")
        public var singleLineTextFields: [Atlassian.Jira.JiraSingleLineTextField]?
        @Named("singleSelectClearableUserPickerFields")
        public var singleSelectClearableUserPickerFields: [Atlassian.Jira.JiraSingleSelectUserPickerField]?
        @Named("singleSelectFields")
        public var singleSelectFields: [Atlassian.Jira.JiraSingleSelectField]?
        @Named("singleVersionPickerFields")
        public var singleVersionPickerFields: [Atlassian.Jira.JiraSingleVersionPickerField]?
        public var status: Atlassian.Jira.JiraStatusInput?
        @Named("timeTrackingField")
        public var timeTrackingField: Atlassian.Jira.JiraTimeTrackingField?
        @Named("urlFields")
        public var urlFields: [Atlassian.Jira.JiraUrlField]?

        public init(
            cascadingSelectFields: [Atlassian.Jira.JiraCascadingSelectField]? = nil,
            clearableNumberFields: [Atlassian.Jira.JiraNumberField]? = nil,
            colorFields: [Atlassian.Jira.JiraColorField]? = nil,
            datePickerFields: [Atlassian.Jira.JiraDateField]? = nil,
            dateTimePickerFields: [Atlassian.Jira.JiraDateTimeField]? = nil,
            issueType: Atlassian.Jira.JiraIssueTypeField? = nil,
            labelsFields: [Atlassian.Jira.JiraLabelsField]? = nil,
            multipleGroupPickerFields: [Atlassian.Jira.JiraMultipleGroupPickerField]? = nil,
            multipleSelectClearableUserPickerFields: [Atlassian.Jira.JiraMultipleSelectUserPickerField]? = nil,
            multipleSelectFields: [Atlassian.Jira.JiraMultipleSelectField]? = nil,
            multipleVersionPickerFields: [Atlassian.Jira.JiraMultipleVersionPickerField]? = nil,
            multiselectComponents: Atlassian.Jira.JiraMultiSelectComponentField? = nil,
            originalEstimateField: Atlassian.Jira.JiraDurationField? = nil,
            priority: Atlassian.Jira.JiraPriorityField? = nil,
            richTextFields: [Atlassian.Jira.JiraRichTextField]? = nil,
            singleGroupPickerFields: [Atlassian.Jira.JiraSingleGroupPickerField]? = nil,
            singleLineTextFields: [Atlassian.Jira.JiraSingleLineTextField]? = nil,
            singleSelectClearableUserPickerFields: [Atlassian.Jira.JiraSingleSelectUserPickerField]? = nil,
            singleSelectFields: [Atlassian.Jira.JiraSingleSelectField]? = nil,
            singleVersionPickerFields: [Atlassian.Jira.JiraSingleVersionPickerField]? = nil,
            status: Atlassian.Jira.JiraStatusInput? = nil,
            timeTrackingField: Atlassian.Jira.JiraTimeTrackingField? = nil,
            urlFields: [Atlassian.Jira.JiraUrlField]? = nil
        ) {
            self.cascadingSelectFields = cascadingSelectFields
            self.clearableNumberFields = clearableNumberFields
            self.colorFields = colorFields
            self.datePickerFields = datePickerFields
            self.dateTimePickerFields = dateTimePickerFields
            self.issueType = issueType
            self.labelsFields = labelsFields
            self.multipleGroupPickerFields = multipleGroupPickerFields
            self.multipleSelectClearableUserPickerFields = multipleSelectClearableUserPickerFields
            self.multipleSelectFields = multipleSelectFields
            self.multipleVersionPickerFields = multipleVersionPickerFields
            self.multiselectComponents = multiselectComponents
            self.originalEstimateField = originalEstimateField
            self.priority = priority
            self.richTextFields = richTextFields
            self.singleGroupPickerFields = singleGroupPickerFields
            self.singleLineTextFields = singleLineTextFields
            self.singleSelectClearableUserPickerFields = singleSelectClearableUserPickerFields
            self.singleSelectFields = singleSelectFields
            self.singleVersionPickerFields = singleVersionPickerFields
            self.status = status
            self.timeTrackingField = timeTrackingField
            self.urlFields = urlFields
        }
    }
}
