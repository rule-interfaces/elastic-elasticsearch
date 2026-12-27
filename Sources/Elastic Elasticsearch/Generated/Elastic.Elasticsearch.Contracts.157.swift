public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.TextStructure {
    public struct FindStructure: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.TextStructure {
    public var findStructure: Elastic.Elasticsearch.Path.TextStructure.FindStructure { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.TextStructure.FindStructure {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts8.TextStructure.FindStructure.RequestValues.CallAsFunctionQuery,
        _ request: [JSON]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.TextStructure.FindStructure.Reply.CallAsFunction {
        try await self.contract.textStructure.findStructure(query, request)
    }
}
