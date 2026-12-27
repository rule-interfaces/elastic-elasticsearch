import Elastic_Elasticsearch
import Elastic_Elasticsearch_Test_Support
import Testing

@Suite struct `Elastic.Elasticsearch.API.Laws Tests` {}

extension `Elastic.Elasticsearch.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Elastic.Elasticsearch.API.Call = .head(.init())
        let api = Elastic.Elasticsearch.API(sending: { request in
            guard request.method == .head, request.target.reference == "/" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: [])
        })

        #expect(try Elastic.Elasticsearch.API.router.request(for: call).target.reference == "/")
        #expect(try Elastic.Elasticsearch.API.Laws.reads(call))
        try await Elastic.Elasticsearch.Path(api).head()
    }
}
