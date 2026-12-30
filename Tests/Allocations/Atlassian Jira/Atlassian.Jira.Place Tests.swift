#if (os(macOS) || os(Linux)) && !DEBUG
    import Atlassian_Jira
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Address of a site`() {
            let place = Atlassian.Jira.Place.site("example")
            Self.record("Atlassian.Jira.Place.address", expected: 2) { Benchmark.consume(place.address) }
        }
    }
#endif
