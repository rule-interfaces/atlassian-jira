#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira_Types_1
    import Benchmark
    import Byte
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("Atlassian.Jira.Indirect.init(_:)", expected: 1) { Benchmark.consume(Atlassian.Jira.Indirect<Swift.Int64>(1)) }
            do {
                let bytes = [Byte](utf8: "1")
                Self.record("Atlassian.Jira.Indirect.Codec.parse(_:)", expected: 1) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try Atlassian.Jira.Indirect<Swift.Int64>.coder.parse(&events)) } catch {}
                }
            }
        }
    }
#endif
