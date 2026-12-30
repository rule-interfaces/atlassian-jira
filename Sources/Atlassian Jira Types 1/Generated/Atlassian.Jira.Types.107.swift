import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusCategory: Hashable, Sendable, JSON.Coded {
        @Named("colorName")
        public var colorName: String?
        public var id: Int64?
        public var key: String?
        public var name: String?
        public var `self`: String?
        @JSON_Macros::Rest
        public var additional: [String: JSON]

        public init(colorName: String? = nil, id: Int64? = nil, key: String? = nil, name: String? = nil, self _self: String? = nil, additional: [String: JSON] = [:]) {
            self.colorName = colorName
            self.id = id
            self.key = key
            self.name = name
            self.`self` = _self
            self.additional = additional
        }
    }
}
