public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum ScalarValue: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case text(String)
        indirect case flag(Bool)
        indirect case text2(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ScalarValue {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .text2(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .text2(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
