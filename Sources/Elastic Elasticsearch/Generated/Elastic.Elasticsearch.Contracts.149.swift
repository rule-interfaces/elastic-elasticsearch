public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Synonyms: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var synonyms: Elastic.Elasticsearch.Path.Synonyms { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Synonyms {
    public func get(from: Int64? = nil, size: Int64? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Synonyms.Reply.GetQuery {
        try await self.contract.synonyms.get(ElasticElasticsearchContracts7.Synonyms.Request.GetQuery(from: from, size: size))
    }
}
