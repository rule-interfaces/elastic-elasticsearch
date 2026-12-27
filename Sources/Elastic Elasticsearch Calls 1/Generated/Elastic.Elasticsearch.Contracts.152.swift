import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.DataStream.Promote {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Promote {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.DataStream.Promote.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Promote.Item {
    public func callAsFunction(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.dataStream.promote(name: self.name, ElasticElasticsearchContracts3.DataStream.Promote.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout))
    }
}
