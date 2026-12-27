#if HTTPClient
    import Byte
    import Elastic_Elasticsearch
    import Elastic_Elasticsearch_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Elastic.Elasticsearch Tests` {}

    extension `Elastic.Elasticsearch Tests` {
        @Test
        func `the client sends a whole bulk request to the cluster, a value to a line, with the key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"took":30,"errors":false,"items":[]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let origin = try IETF.RFC.`3986`.URI("https://cluster.example:9200")
            let client = try Elastic.Elasticsearch.client(at: origin, key: "key", over: network)

            _ = try await Elastic.Elasticsearch.Path(Elastic.Elasticsearch.API(over: client)).bulk(
                .init(),
                [
                    .bulkOperation(.init(delete: .init(id: "2", index: "test"))),
                    .object(["field1": "value1"]),
                ]
            )
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://cluster.example:9200/_bulk")
            #expect(request.headers[.authorization].map(\.text) == ["ApiKey key"])
            #expect(request.headers[.accept].map(\.text) == ["application/json"])
            #expect(request.headers[.contentType].map(\.text) == ["application/x-ndjson"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == "{\"delete\":{\"_id\":\"2\",\"_index\":\"test\"}}\n{\"field1\":\"value1\"}\n"
            )
        }
    }
#endif
