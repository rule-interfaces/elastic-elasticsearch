public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsChangeType: Hashable, Sendable, JSON.Coded {
        public var dip: Elastic.Elasticsearch.AggregationsDip?
        public var distributionChange: Elastic.Elasticsearch.AggregationsDistributionChange?
        public var indeterminable: Elastic.Elasticsearch.AggregationsIndeterminable?
        public var nonStationary: Elastic.Elasticsearch.AggregationsNonStationary?
        public var spike: Elastic.Elasticsearch.AggregationsSpike?
        public var stationary: JSON?
        public var stepChange: Elastic.Elasticsearch.AggregationsStepChange?
        public var trendChange: Elastic.Elasticsearch.AggregationsTrendChange?

        public init(
            dip: Elastic.Elasticsearch.AggregationsDip? = nil,
            distributionChange: Elastic.Elasticsearch.AggregationsDistributionChange? = nil,
            indeterminable: Elastic.Elasticsearch.AggregationsIndeterminable? = nil,
            nonStationary: Elastic.Elasticsearch.AggregationsNonStationary? = nil,
            spike: Elastic.Elasticsearch.AggregationsSpike? = nil,
            stationary: JSON? = nil,
            stepChange: Elastic.Elasticsearch.AggregationsStepChange? = nil,
            trendChange: Elastic.Elasticsearch.AggregationsTrendChange? = nil
        ) {
            self.dip = dip
            self.distributionChange = distributionChange
            self.indeterminable = indeterminable
            self.nonStationary = nonStationary
            self.spike = spike
            self.stationary = stationary
            self.stepChange = stepChange
            self.trendChange = trendChange
        }
    }
}
