#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_3986
    import Llms_Txt
    import Testing

    extension Allocations {
        static let llmsURI: IETF.RFC.`3986`.URI = {
            do throws(IETF.RFC.`3986`.Error) {
                return try IETF.RFC.`3986`.URI("https://rule.law/apps.md")
            } catch {
                fatalError("\(error)")
            }
        }()

        static let llmsLink = Llmstxt.Link("Apps", Self.llmsURI)

        static let llmsSection = Llmstxt.Section("Docs", links: [Self.llmsLink])

        static let llmsText = "# rule.law\n\n> Rules.\n\n## Docs\n\n- [Apps](https://rule.law/apps.md)\n"

        static let llmsBytes = Array(Self.llmsText.utf8)

        @Test
        func `Link init`() {
            Self.record("Llmstxt.Link.init(_:_:note:)", expected: 0) {
                Benchmark.consume(Llmstxt.Link("Apps", Self.llmsURI, note: "Every app"))
            }
        }

        @Test
        func `Section init building links`() {
            Self.record("Llmstxt.Section.init(_:links:)", expected: 2) {
                Benchmark.consume(Llmstxt.Section("Docs") { Self.llmsLink })
            }
        }

        @Test
        func `File init building sections`() {
            Self.record("Llmstxt.File.init(title:summary:details:sections:)", expected: 2) {
                Benchmark.consume(Llmstxt.File(title: "rule.law") { Self.llmsSection })
            }
        }

        @Test
        func `File init parsing text`() {
            Self.record("Llmstxt.File.init(parsing:)", expected: 26) {
                do throws(Llmstxt.File.Error) {
                    Benchmark.consume(try Llmstxt.File(parsing: Self.llmsText))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }

        @Test
        func `File init parsing bytes`() {
            Self.record("Llmstxt.File.init(parsing:)", expected: 26) {
                do throws(Llmstxt.File.Error) {
                    Benchmark.consume(try Llmstxt.File(parsing: Self.llmsBytes))
                } catch {
                    Benchmark.consume(error)
                }
            }
        }
    }
#endif
