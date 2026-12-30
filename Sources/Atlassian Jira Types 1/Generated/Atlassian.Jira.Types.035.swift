public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociationContextObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var identifier: JSON?

        public init(type: String, identifier: JSON? = nil) {
            self.type = type
            self.identifier = identifier
        }
    }
}

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldIdentifierObject: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var identifier: JSON?

        public init(type: String, identifier: JSON? = nil) {
            self.type = type
            self.identifier = identifier
        }
    }
}
