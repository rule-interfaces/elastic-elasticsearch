public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item.Fleet {
    public struct FleetMsearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Fleet {
    public var fleetMsearch: Elastic.Elasticsearch.Path.Item.Fleet.FleetMsearch { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Fleet.FleetMsearch {
    public func get(
        _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetIndexQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.GetIndex {
        try await self.contract.fleet.fleetMsearch.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionIndexQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.CallAsFunctionIndex {
        try await self.contract.fleet.fleetMsearch(index: self.index, query, request)
    }
}
