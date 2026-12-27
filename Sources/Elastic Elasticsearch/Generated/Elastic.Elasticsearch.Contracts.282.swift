public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct Analyze: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var analyze: Elastic.Elasticsearch.Path.Item.Analyze { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Analyze {
    public func get(
        _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.GetIndex {
        try await self.contract.analyze.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts3.Analyze.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Analyze.Reply.CallAsFunctionIndex {
        try await self.contract.analyze(index: self.index, query, request)
    }
}
