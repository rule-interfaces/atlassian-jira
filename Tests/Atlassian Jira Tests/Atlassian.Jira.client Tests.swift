#if HTTPClient
    import Atlassian_Jira
    import Atlassian_Jira_HTTP_Client
    import Byte
    import Email
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Atlassian.Jira.client Tests` {}

    extension `Atlassian.Jira.client Tests` {
        private static func sent(_ call: (HTTP.Client) async throws -> Void) async throws -> HTTP.Router.Request {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .created, headers: [], content: #"{"id":"10000","key":"ED-24"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            try await call(network)
            return try #require(asked.withLock { $0.first })
        }

        private static func text(_ request: HTTP.Router.Request) -> String {
            String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
        }

        @Test
        func `the client sends a whole request to the site, with the address and the API token`() async throws {
            let request = try await Self.sent { network in
                let client = try Atlassian.Jira.client(at: .site("example"), email: Email.Address("ada@example.com"), token: "token", over: network)
                _ = try await Atlassian.Jira.Path(Atlassian.Jira.API(over: client)).issue.create(updateHistory: true, fields: ["summary": "Broken"])
            }

            #expect(request.method == .post)
            #expect(request.target.reference == "https://example.atlassian.net/rest/api/3/issue?updateHistory=true")
            #expect(request.headers[.authorization].map(\.text) == ["Basic YWRhQGV4YW1wbGUuY29tOnRva2Vu"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(request.headers[.init(unchecked: "X-Atlassian-Token")].map(\.text) == ["no-check"])
            #expect(Self.text(request) == #"{"fields":{"summary":"Broken"}}"#)
        }

        @Test
        func `an access token goes to Atlassian's gateway as a bearer token`() async throws {
            let request = try await Self.sent { network in
                let client = try Atlassian.Jira.client(at: .cloud(id: "35273b54"), token: .init("token"), over: network)
                _ = try await Atlassian.Jira.Path(Atlassian.Jira.API(over: client)).issue("ED-24").get()
            }

            #expect(request.target.reference == "https://api.atlassian.com/ex/jira/35273b54/rest/api/3/issue/ED-24")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
        }

        @Test(arguments: ["exa mple", "example]"])
        func `a site whose name is no part of an address makes no client`(site: String) {
            #expect(throws: IETF.RFC.`9110`.Field.Error.self) {
                _ = try Atlassian.Jira.client(at: .site(site), token: .init("token"), over: .answered { _ in HTTP.Router.Response(status: .ok) })
            }
        }
    }
#endif
