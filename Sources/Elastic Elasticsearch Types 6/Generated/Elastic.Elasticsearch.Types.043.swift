public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfoDefaults: Hashable, Sendable, JSON.Coded {
        public var anomalyDetectors: Elastic.Elasticsearch.MlInfoAnomalyDetectors
        public var datafeeds: Elastic.Elasticsearch.MlInfoDatafeeds
        public var modelPlatformVariant: Elastic.Elasticsearch.MlInfoDefaults.ModelPlatformVariant

        public init(
            anomalyDetectors: Elastic.Elasticsearch.MlInfoAnomalyDetectors,
            datafeeds: Elastic.Elasticsearch.MlInfoDatafeeds,
            modelPlatformVariant: Elastic.Elasticsearch.MlInfoDefaults.ModelPlatformVariant
        ) {
            self.anomalyDetectors = anomalyDetectors
            self.datafeeds = datafeeds
            self.modelPlatformVariant = modelPlatformVariant
        }
    }
}

extension Elastic.Elasticsearch.MlInfoDefaults.ModelPlatformVariant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linux-x86_64": .linuxX8664
            case "platform_agnostic": .platformAgnostic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linuxX8664: "linux-x86_64"
        case .platformAgnostic: "platform_agnostic"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.MlInfoDefaults {
    public enum ModelPlatformVariant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linuxX8664
        case platformAgnostic
        case other(String)
    }
}
