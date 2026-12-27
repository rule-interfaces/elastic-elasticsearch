public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Sql {
    public struct Close: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Sql {
    public var close: Elastic.Elasticsearch.Path.Sql.Close { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Sql.Close {
    public func callAsFunction(cursor: String) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Sql.Close.Reply.CallAsFunction {
        try await self.contract.sql.close(ElasticElasticsearchContracts7.Sql.Close.RequestValues.CallAsFunction(cursor: cursor))
    }
}
