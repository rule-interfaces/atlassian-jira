import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerForProjectFeatures: Hashable, Sendable, JSON.Coded {
        public var features: [Atlassian.Jira.ProjectFeature]?

        public init(features: [Atlassian.Jira.ProjectFeature]? = nil) {
            self.features = features
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectEmailAddress: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        @Named("emailAddressStatus")
        public var emailAddressStatus: [String]?

        public init(emailAddress: String? = nil, emailAddressStatus: [String]? = nil) {
            self.emailAddress = emailAddress
            self.emailAddressStatus = emailAddressStatus
        }
    }
}
