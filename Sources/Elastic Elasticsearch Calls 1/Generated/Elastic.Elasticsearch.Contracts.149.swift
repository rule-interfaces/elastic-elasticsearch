import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.DataStream.Migrate {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Migrate {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.DataStream.Migrate.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Migrate.Item {
    public func callAsFunction(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.migrate(name: self.name, ElasticElasticsearchContracts3.DataStream.Migrate.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
