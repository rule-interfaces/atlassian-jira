import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusMigration: Hashable, Sendable, JSON.Coded {
        @Named("newStatusReference")
        public var newStatusReference: String
        @Named("oldStatusReference")
        public var oldStatusReference: String
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(newStatusReference: String, oldStatusReference: String, additional: [String: JSON] = [:]) {
            self.newStatusReference = newStatusReference
            self.oldStatusReference = oldStatusReference
            self.additional = additional
        }
    }
}
