CREATE XML SCHEMA COLLECTION [dbo].[ProductSchema]
    AS N'<xsd:schema xmlns:xsd="http://www.w3.org/2001/XMLSchema">
  <xsd:element name="Product" type="ProductAttributes" />
  <xsd:complexType name="ProductAttributes">
    <xsd:complexContent>
      <xsd:restriction base="xsd:anyType">
        <xsd:sequence>
          <xsd:element name="Name" type="xsd:string" />
          <xsd:element name="Price" type="xsd:decimal" />
          <xsd:element name="Weight" type="xsd:int" />
          <xsd:element name="Color" type="xsd:string" />
          <xsd:element name="Material" type="xsd:string" />
        </xsd:sequence>
      </xsd:restriction>
    </xsd:complexContent>
  </xsd:complexType>
</xsd:schema>';

