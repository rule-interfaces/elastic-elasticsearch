public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.TextStructure {
    public struct FindMessageStructure: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.TextStructure {
    public var findMessageStructure: Elastic.Elasticsearch.Path.TextStructure.FindMessageStructure { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.TextStructure.FindMessageStructure {
    public func get(
        _ query: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Reply.Get {
        try await self.contract.textStructure.findMessageStructure.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindMessageStructure.Reply.CallAsFunction {
        try await self.contract.textStructure.findMessageStructure(query, request)
    }
}
