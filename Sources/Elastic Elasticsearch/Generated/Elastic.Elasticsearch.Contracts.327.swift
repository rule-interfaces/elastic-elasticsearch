public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.ItemStep {
    public struct Rollover: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let alias: String
    }
}

extension Elastic.Elasticsearch.Path.ItemStep {
    public var rollover: Elastic.Elasticsearch.Path.ItemStep.Rollover { .init(contract: contract, alias: alias) }
}

extension Elastic.Elasticsearch.Path.ItemStep.Rollover {
    public func callAsFunction(
        dryRun: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        waitForActiveShards: Elastic.Elasticsearch.TypesWaitForActiveShardsForm? = nil,
        lazy: Bool? = nil,
        aliases: [String: Elastic.Elasticsearch.IndicesAlias]? = nil,
        conditions: Elastic.Elasticsearch.IndicesRolloverRolloverConditions? = nil,
        mappings: Elastic.Elasticsearch.MappingTypeMapping? = nil,
        settings: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Rollover.Reply.CallAsFunctionAliasQuery {
        try await self.contract.rollover(
            alias: self.alias,
            ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery2(
                dryRun: dryRun,
                masterTimeout: masterTimeout,
                timeout: timeout,
                waitForActiveShards: waitForActiveShards,
                lazy: lazy
            ),
            ElasticElasticsearchContracts3.Rollover.RequestValues.CallAsFunctionAliasQuery(aliases: aliases, conditions: conditions, mappings: mappings, settings: settings)
        )
    }
}
