public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Fleet {
    public struct FleetSearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Fleet {
    public var fleetSearch: Elastic.Elasticsearch.Path.Item.Fleet.FleetSearch { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Fleet.FleetSearch {
    public func get(
        _ query: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetSearch.Reply.Get {
        try await self.contract.fleet.fleetSearch.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Fleet.FleetSearch.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetSearch.Reply.CallAsFunction {
        try await self.contract.fleet.fleetSearch(index: self.index, query, request)
    }
}
