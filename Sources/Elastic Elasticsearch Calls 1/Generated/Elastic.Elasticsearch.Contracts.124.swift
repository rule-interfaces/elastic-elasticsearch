public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Fleet {
    public struct FleetMsearch: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Fleet {
    public var fleetMsearch: Elastic.Elasticsearch.Path.Fleet.FleetMsearch { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Fleet.FleetMsearch {
    public func get(
        _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.GetQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.GetQuery {
        try await self.contract.fleet.fleetMsearch.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Fleet.FleetMsearch.RequestValues.CallAsFunctionQuery,
        _ request: [Elastic.Elasticsearch.MsearchRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Fleet.FleetMsearch.Reply.CallAsFunctionQuery {
        try await self.contract.fleet.fleetMsearch(query, request)
    }
}
