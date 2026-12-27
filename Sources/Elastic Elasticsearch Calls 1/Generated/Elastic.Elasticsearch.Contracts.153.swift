public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.DataStream {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.DataStream.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public func get(
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        includeDefaults: Bool? = nil,
        masterTimeout: String? = nil,
        verbose: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Reply.GetName {
        try await self.contract.dataStream.get(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Request.GetNameQuery(expandWildcards: expandWildcards, includeDefaults: includeDefaults, masterTimeout: masterTimeout, verbose: verbose)
        )
    }

    public func replace(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.replace(name: self.name, ElasticElasticsearchContracts3.DataStream.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func delete(
        masterTimeout: String? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.delete(name: self.name, ElasticElasticsearchContracts3.DataStream.Request.DeleteQuery(masterTimeout: masterTimeout, expandWildcards: expandWildcards))
    }
}
