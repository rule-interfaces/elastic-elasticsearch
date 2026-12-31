public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Dest: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let source: String
        package let dest: String
    }
}

extension Elastic.Elasticsearch.Path {
    public func dest(_ source: String, _ dest: String) -> Elastic.Elasticsearch.Path.Dest { .init(contract: contract, source: source, dest: dest) }
}

extension Elastic.Elasticsearch.Path.Dest {
    public func callAsFunction(
        mappingsOverride: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        settingsOverride: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
        removeIndexBlocks: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.CreateFrom.Reply.CallAsFunction {
        try await self.contract.createFrom(
            source: self.source,
            dest: self.dest,
            ElasticElasticsearchContracts3.CreateFrom.RequestValues.CallAsFunction(mappingsOverride: mappingsOverride, settingsOverride: settingsOverride, removeIndexBlocks: removeIndexBlocks)
        )
    }

    public func put(
        mappingsOverride: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        settingsOverride: Elastic.Elasticsearch.IndicesIndexSettings? = nil,
        removeIndexBlocks: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.CreateFrom.Reply.Put {
        try await self.contract.createFrom.put(
            source: self.source,
            dest: self.dest,
            ElasticElasticsearchContracts3.CreateFrom.RequestValues.Put(mappingsOverride: mappingsOverride, settingsOverride: settingsOverride, removeIndexBlocks: removeIndexBlocks)
        )
    }
}
