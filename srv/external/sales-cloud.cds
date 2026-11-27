@path: '/sap/c4c/odata/v1/c4codataapi'
service SalesCloud {
    @readonly
    entity CorporateAccountCollection {
        key ObjectID             : String(40);
            AccountID            : String(40);
            Name                 : String(255);
            Address              : String(255);
            LifeCycleStatusCode  : String(2);
            RoleCode             : String(20);
    }

    @readonly
    entity ProductCollection {
        key ObjectID : String(40);
            ID       : String(40);
            ProductID : String(40);
            Name     : String(255);
            Description : String(255);
            BaseUOMText : String(10);
            Status   : String(2);
    }

    // Sprachabhaengige Produktbeschreibungen (ein Eintrag pro Sprache).
    // ProductCollection.Description ist leer, wenn der Text nur hier steht.
    @readonly
    entity ProductOtherDescriptionsCollection {
        key ObjectID       : String(40);
            ParentObjectID : String(40);
            ProductID      : String(40);
            Language       : String(10);
            Description    : String(255);
    }

    @readonly
    entity InternalPriceDiscountListItemsCollection {
        key ObjectID      : String(40);
            ParentObjectID : String(40);
            PriceDiscountListID : String(40);
            ProductID      : String(40);
            Amount         : Decimal(15, 3);
    }

    entity CustomerOrderCollection {
        key ObjectID     : String(70);
            ID           : String(35);
            BuyerPartyID : String(60);
            SalesUnitPartyID : String(60);
            // "Owner" in der Sales-Cloud-Oberflaeche.
            EmployeeResponsiblePartyID : String(60);
            DateTime     : Timestamp;
    }

    // Mitarbeiterstamm, um die angemeldete Person per E-Mail zu finden.
    @readonly
    entity EmployeeCollection {
        key ObjectID   : String(70);
            EmployeeID : String(20);
            Email      : String(255);
    }

    entity CustomerOrderItemCollection {
        key ObjectID   : String(70);
            ParentObjectID : String(70);
            SalesOrderID : String(35);
            ProductID    : String(40);
            ID           : String(35);
            Quantity     : Decimal(15, 3);
    }
}