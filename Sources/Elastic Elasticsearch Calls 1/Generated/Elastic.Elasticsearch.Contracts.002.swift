public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch {
    public struct Path: Sendable {
        package let contract: ElasticElasticsearchContracts.API

        public init(_ api: ElasticElasticsearchContracts.API) { contract = api }
    }
}

extension Elastic.Elasticsearch.Path {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts.API.Reply.Get { try await self.contract.get() }

    public func head() async throws(Elastic.Elasticsearch.Failure) { try await self.contract.head() }
}
