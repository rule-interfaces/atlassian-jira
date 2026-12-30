#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira
    import Atlassian_Jira_HTTP_Client
    import Benchmark
    import Email
    import HTTP
    import HTTP_Client
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with an address and the API token`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let email = try Email.Address("ada@example.com")
            let token: Atlassian.Jira.Token = "token"
            Self.record("Atlassian.Jira.client(at:email:token:over:)", expected: 26) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Atlassian.Jira.client(at: .site("example"), email: email, token: token, over: network))
                } catch {}
            }
        }

        @Test
        func `Client with an access token`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let token: Atlassian.Jira.Access.Token = "token"
            Self.record("Atlassian.Jira.client(at:token:over:)", expected: 24) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Atlassian.Jira.client(at: .cloud(id: "35273b54"), token: token, over: network))
                } catch {}
            }
        }
    }
#endif
