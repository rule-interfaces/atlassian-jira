public import Atlassian_Jira_Types_1
public import Coder
import Coder_Macros
import Form_IETF_RFC_3986
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Issue: Hashable, Sendable, JSON.Coded {
        public var changelog: Atlassian.Jira.PageOfChangelogs?
        public var editmeta: Atlassian.Jira.IssueUpdateMetadata?
        public var expand: String?
        public var fields: JSON?
        @Named("fieldsToInclude")
        public var fieldsToInclude: Atlassian.Jira.IncludedFields?
        public var id: String?
        public var key: String?
        public var names: [String: String]?
        public var operations: Atlassian.Jira.Operations?
        public var properties: [String: JSON]?
        @Named("renderedFields")
        public var renderedFields: [String: JSON]?
        public var schema: [String: Atlassian.Jira.JsonType]?
        public var `self`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var transitions: [Atlassian.Jira.IssueTransition]?
        @Named("versionedRepresentations")
        public var versionedRepresentations: [String: [String: JSON]]?

        public init(
            changelog: Atlassian.Jira.PageOfChangelogs? = nil,
            editmeta: Atlassian.Jira.IssueUpdateMetadata? = nil,
            expand: String? = nil,
            fields: JSON? = nil,
            fieldsToInclude: Atlassian.Jira.IncludedFields? = nil,
            id: String? = nil,
            key: String? = nil,
            names: [String: String]? = nil,
            operations: Atlassian.Jira.Operations? = nil,
            properties: [String: JSON]? = nil,
            renderedFields: [String: JSON]? = nil,
            schema: [String: Atlassian.Jira.JsonType]? = nil,
            self _self: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            transitions: [Atlassian.Jira.IssueTransition]? = nil,
            versionedRepresentations: [String: [String: JSON]]? = nil
        ) {
            self.changelog = changelog
            self.editmeta = editmeta
            self.expand = expand
            self.fields = fields
            self.fieldsToInclude = fieldsToInclude
            self.id = id
            self.key = key
            self.names = names
            self.operations = operations
            self.properties = properties
            self.renderedFields = renderedFields
            self.schema = schema
            self.`self` = _self
            self.transitions = transitions
            self.versionedRepresentations = versionedRepresentations
        }
    }
}
