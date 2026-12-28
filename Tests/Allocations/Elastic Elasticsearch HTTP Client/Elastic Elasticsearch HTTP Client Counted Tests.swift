#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Elastic_Elasticsearch
    import Elastic_Elasticsearch_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Client with the key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://cluster.example:9200")
            let key: Elastic.Elasticsearch.Key = "key"
            Self.record("Elastic.Elasticsearch.client(at:key:over:)", expected: 15) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Elastic.Elasticsearch.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
