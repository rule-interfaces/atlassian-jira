#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira_Types_1
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Atlassian.Jira.Alternatives.parse(_:) reads a value`() {
            let coding = Atlassian.Jira.Alternatives<JSON>(
                read: { (json: JSON) throws(JSON.Error) in json },
                write: { (json: JSON) throws(JSON.Error) in json }
            )
            let bytes = [Byte](utf8: "true")
            Self.record("Atlassian.Jira.Alternatives.parse(_:)", expected: 0) {
                let span = bytes.span
                var events = JSON.Span.Stream(span)
                do { Benchmark.consume(try coding.parse(&events)) } catch {}
            }
        }
    }
#endif
