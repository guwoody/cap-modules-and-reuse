using guwoody.common.T from '@guwoody/common';

//Use abreviations as of minimal setup for a simple thing to work
context schema {
    entity E {
        ID: Integer;
        e:  T;
    }

    service S {
        entity E as projection on schema.E;
    }
}