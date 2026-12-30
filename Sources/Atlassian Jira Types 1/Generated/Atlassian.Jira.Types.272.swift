import Coder_Macros
public import JSON
public import JSON_Macros

extension Atlassian.Jira {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedactionPosition: Hashable, Sendable, JSON.Coded {
        @Named("expectedText")
        public var expectedText: String
        public var from: Int32
        public var to: Int32
        @Named("adfPointer")
        public var adfPointer: String?

        public init(expectedText: String, from: Int32, to: Int32, adfPointer: String? = nil) {
            self.expectedText = expectedText
            self.from = from
            self.to = to
            self.adfPointer = adfPointer
        }
    }
}
