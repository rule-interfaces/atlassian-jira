enum Values {
    static let rules: [Coder.Text<IETF.RFC.`9562`.UUID>] = [Coder.Text("b4d6cbdc-59f5-11e9-8647-d663bd873d93", read: { (text: Swift.String) throws in try IETF.RFC.`9562`.UUID(text) })]
}
