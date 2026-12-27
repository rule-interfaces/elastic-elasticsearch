public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct QueryRules: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var queryRules: Elastic.Elasticsearch.Path.QueryRules { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.QueryRules {
    public func get(from: Int64? = nil, size: Int64? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts6.QueryRules.Reply.GetQuery {
        try await self.contract.queryRules.get(ElasticElasticsearchContracts6.QueryRules.Request.GetQuery(from: from, size: size))
    }
}
