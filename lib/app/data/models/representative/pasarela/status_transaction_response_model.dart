// To parse this JSON data, do
//
//     final statusTransactionResponseModel = statusTransactionResponseModelFromJson(jsonString);

import 'dart:convert';

StatusTransactionResponseModel statusTransactionResponseModelFromJson(String str) => StatusTransactionResponseModel.fromJson(json.decode(str));

String statusTransactionResponseModelToJson(StatusTransactionResponseModel data) => json.encode(data.toJson());

class StatusTransactionResponseModel {
    bool? ok;
    dynamic observacion;
    DataResultTransaction? datos;
    bool? verNotas;

    StatusTransactionResponseModel({
        this.ok,
        this.observacion,
        this.datos,
        this.verNotas,
    });

    factory StatusTransactionResponseModel.fromJson(Map<String, dynamic> json) => StatusTransactionResponseModel(
        ok: json["ok"],
        observacion: json["observacion"],
        datos: json["datos"] == null ? null : DataResultTransaction.fromJson(json["datos"]),
        verNotas: json["ver_notas"],
    );

    Map<String, dynamic> toJson() => {
        "ok": ok,
        "observacion": observacion,
        "datos": datos?.toJson(),
        "ver_notas": verNotas,
    };
}

class DataResultTransaction {
    String? id;
    String? paymentType;
    String? paymentBrand;
    String? amount;
    String? currency;
    String? descriptor;
    String? merchantTransactionId;
    Resultt? result;
    ResultDetails? resultDetails;
    Card? card;
    Customer? customer;
    Billing? billing;
    Shipping? shipping;
    CustomParameters? customParameters;
    Risk? risk;
    Cart? cart;
    String? buildNumber;
    String? timestamp;
    String? ndc;

    DataResultTransaction({
        this.id,
        this.paymentType,
        this.paymentBrand,
        this.amount,
        this.currency,
        this.descriptor,
        this.merchantTransactionId,
        this.result,
        this.resultDetails,
        this.card,
        this.customer,
        this.billing,
        this.shipping,
        this.customParameters,
        this.risk,
        this.cart,
        this.buildNumber,
        this.timestamp,
        this.ndc,
    });

    factory DataResultTransaction.fromJson(Map<String, dynamic> json) => DataResultTransaction(
        id: json["id"],
        paymentType: json["paymentType"],
        paymentBrand: json["paymentBrand"],
        amount: json["amount"],
        currency: json["currency"],
        descriptor: json["descriptor"],
        merchantTransactionId: json["merchantTransactionId"],
        result: json["result"] == null ? null : Resultt.fromJson(json["result"]),
        resultDetails: json["resultDetails"] == null ? null : ResultDetails.fromJson(json["resultDetails"]),
        card: json["card"] == null ? null : Card.fromJson(json["card"]),
        customer: json["customer"] == null ? null : Customer.fromJson(json["customer"]),
        billing: json["billing"] == null ? null : Billing.fromJson(json["billing"]),
        shipping: json["shipping"] == null ? null : Shipping.fromJson(json["shipping"]),
        customParameters: json["customParameters"] == null ? null : CustomParameters.fromJson(json["customParameters"]),
        risk: json["risk"] == null ? null : Risk.fromJson(json["risk"]),
        cart: json["cart"] == null ? null : Cart.fromJson(json["cart"]),
        buildNumber: json["buildNumber"],
        timestamp: json["timestamp"],
        ndc: json["ndc"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "paymentType": paymentType,
        "paymentBrand": paymentBrand,
        "amount": amount,
        "currency": currency,
        "descriptor": descriptor,
        "merchantTransactionId": merchantTransactionId,
        "result": result?.toJson(),
        "resultDetails": resultDetails?.toJson(),
        "card": card?.toJson(),
        "customer": customer?.toJson(),
        "billing": billing?.toJson(),
        "shipping": shipping?.toJson(),
        "customParameters": customParameters?.toJson(),
        "risk": risk?.toJson(),
        "cart": cart?.toJson(),
        "buildNumber": buildNumber,
        "timestamp": timestamp,
        "ndc": ndc,
    };
}

class Billing {
    String? street1;
    String? postcode;
    String? country;

    Billing({
        this.street1,
        this.postcode,
        this.country,
    });

    factory Billing.fromJson(Map<String, dynamic> json) => Billing(
        street1: json["street1"],
        postcode: json["postcode"],
        country: json["country"],
    );

    Map<String, dynamic> toJson() => {
        "street1": street1,
        "postcode": postcode,
        "country": country,
    };
}

class Card {
    String? bin;
    String? binCountry;
    String? last4Digits;
    String? holder;
    String? expiryMonth;
    String? expiryYear;

    Card({
        this.bin,
        this.binCountry,
        this.last4Digits,
        this.holder,
        this.expiryMonth,
        this.expiryYear,
    });

    factory Card.fromJson(Map<String, dynamic> json) => Card(
        bin: json["bin"],
        binCountry: json["binCountry"],
        last4Digits: json["last4Digits"],
        holder: json["holder"],
        expiryMonth: json["expiryMonth"],
        expiryYear: json["expiryYear"],
    );

    Map<String, dynamic> toJson() => {
        "bin": bin,
        "binCountry": binCountry,
        "last4Digits": last4Digits,
        "holder": holder,
        "expiryMonth": expiryMonth,
        "expiryYear": expiryYear,
    };
}

class Cart {
    List<Item>? items;

    Cart({
        this.items,
    });

    factory Cart.fromJson(Map<String, dynamic> json) => Cart(
        items: json["items"] == null ? [] : List<Item>.from(json["items"]!.map((x) => Item.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "items": items == null ? [] : List<dynamic>.from(items!.map((x) => x.toJson())),
    };
}

class Item {
    String? name;
    String? description;
    String? quantity;
    String? price;

    Item({
        this.name,
        this.description,
        this.quantity,
        this.price,
    });

    factory Item.fromJson(Map<String, dynamic> json) => Item(
        name: json["name"],
        description: json["description"],
        quantity: json["quantity"],
        price: json["price"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "description": description,
        "quantity": quantity,
        "price": price,
    };
}

class CustomParameters {
    String? shopperValBaseimp;
    String? shopperMsdkIntegrationType;
    String? shopperDevice;
    String? ctpeDescriptorTemplate;
    String? shopperOs;
    String? shopperEci;
    String? shopperMid;
    String? shopperPserv;
    String? shopperMsdkVersion;
    String? shopperValBase0;
    String? shopperTid;
    String? shopperValIva;
    String? shopperVersiondf;

    CustomParameters({
        this.shopperValBaseimp,
        this.shopperMsdkIntegrationType,
        this.shopperDevice,
        this.ctpeDescriptorTemplate,
        this.shopperOs,
        this.shopperEci,
        this.shopperMid,
        this.shopperPserv,
        this.shopperMsdkVersion,
        this.shopperValBase0,
        this.shopperTid,
        this.shopperValIva,
        this.shopperVersiondf,
    });

    factory CustomParameters.fromJson(Map<String, dynamic> json) => CustomParameters(
        shopperValBaseimp: json["SHOPPER_VAL_BASEIMP"],
        shopperMsdkIntegrationType: json["SHOPPER_MSDKIntegrationType"],
        shopperDevice: json["SHOPPER_device"],
        ctpeDescriptorTemplate: json["CTPE_DESCRIPTOR_TEMPLATE"],
        shopperOs: json["SHOPPER_OS"],
        shopperEci: json["SHOPPER_ECI"],
        shopperMid: json["SHOPPER_MID"],
        shopperPserv: json["SHOPPER_PSERV"],
        shopperMsdkVersion: json["SHOPPER_MSDKVersion"],
        shopperValBase0: json["SHOPPER_VAL_BASE0"],
        shopperTid: json["SHOPPER_TID"],
        shopperValIva: json["SHOPPER_VAL_IVA"],
        shopperVersiondf: json["SHOPPER_VERSIONDF"],
    );

    Map<String, dynamic> toJson() => {
        "SHOPPER_VAL_BASEIMP": shopperValBaseimp,
        "SHOPPER_MSDKIntegrationType": shopperMsdkIntegrationType,
        "SHOPPER_device": shopperDevice,
        "CTPE_DESCRIPTOR_TEMPLATE": ctpeDescriptorTemplate,
        "SHOPPER_OS": shopperOs,
        "SHOPPER_ECI": shopperEci,
        "SHOPPER_MID": shopperMid,
        "SHOPPER_PSERV": shopperPserv,
        "SHOPPER_MSDKVersion": shopperMsdkVersion,
        "SHOPPER_VAL_BASE0": shopperValBase0,
        "SHOPPER_TID": shopperTid,
        "SHOPPER_VAL_IVA": shopperValIva,
        "SHOPPER_VERSIONDF": shopperVersiondf,
    };
}

class Customer {
    String? givenName;
    String? surname;
    String? middleName;
    String? merchantCustomerId;
    String? phone;
    String? email;
    String? identificationDocType;
    String? identificationDocId;
    String? ip;
    String? ipCountry;

    Customer({
        this.givenName,
        this.surname,
        this.middleName,
        this.merchantCustomerId,
        this.phone,
        this.email,
        this.identificationDocType,
        this.identificationDocId,
        this.ip,
        this.ipCountry,
    });

    factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        givenName: json["givenName"],
        surname: json["surname"],
        middleName: json["middleName"],
        merchantCustomerId: json["merchantCustomerId"],
        phone: json["phone"],
        email: json["email"],
        identificationDocType: json["identificationDocType"],
        identificationDocId: json["identificationDocId"],
        ip: json["ip"],
        ipCountry: json["ipCountry"],
    );

    Map<String, dynamic> toJson() => {
        "givenName": givenName,
        "surname": surname,
        "middleName": middleName,
        "merchantCustomerId": merchantCustomerId,
        "phone": phone,
        "email": email,
        "identificationDocType": identificationDocType,
        "identificationDocId": identificationDocId,
        "ip": ip,
        "ipCountry": ipCountry,
    };
}

class Resultt {
    String? code;
    String? description;

    Resultt({
        this.code,
        this.description,
    });

    factory Resultt.fromJson(Map<String, dynamic> json) => Resultt(
        code: json["code"],
        description: json["description"],
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "description": description,
    };
}

class ResultDetails {
    String? authCode;
    String? connectorTxId1;
    String? referenceNbr;
    String? batchNo;
    String? totalAmount;
    String? response;
    String? extendedDescription;
    String? clearingInstituteName;
    String? cardType;
    String? acquirerCode;
    String? acquirerResponse;
    String? referenceNo;
    DateTime? acquirerTimestamp;

    ResultDetails({
        this.authCode,
        this.connectorTxId1,
        this.referenceNbr,
        this.batchNo,
        this.totalAmount,
        this.response,
        this.extendedDescription,
        this.clearingInstituteName,
        this.cardType,
        this.acquirerCode,
        this.acquirerResponse,
        this.referenceNo,
        this.acquirerTimestamp,
    });

    factory ResultDetails.fromJson(Map<String, dynamic> json) => ResultDetails(
        authCode: json["AuthCode"],
        connectorTxId1: json["ConnectorTxID1"],
        referenceNbr: json["ReferenceNbr"],
        batchNo: json["BatchNo"],
        totalAmount: json["TotalAmount"],
        response: json["Response"],
        extendedDescription: json["ExtendedDescription"],
        clearingInstituteName: json["clearingInstituteName"],
        cardType: json["CardType"],
        acquirerCode: json["AcquirerCode"],
        acquirerResponse: json["AcquirerResponse"],
        referenceNo: json["ReferenceNo"],
        acquirerTimestamp: json["AcquirerTimestamp"] == null ? null : DateTime.parse(json["AcquirerTimestamp"]),
    );

    Map<String, dynamic> toJson() => {
        "AuthCode": authCode,
        "ConnectorTxID1": connectorTxId1,
        "ReferenceNbr": referenceNbr,
        "BatchNo": batchNo,
        "TotalAmount": totalAmount,
        "Response": response,
        "ExtendedDescription": extendedDescription,
        "clearingInstituteName": clearingInstituteName,
        "CardType": cardType,
        "AcquirerCode": acquirerCode,
        "AcquirerResponse": acquirerResponse,
        "ReferenceNo": referenceNo,
        "AcquirerTimestamp": acquirerTimestamp?.toIso8601String(),
    };
}

class Risk {
    String? score;

    Risk({
        this.score,
    });

    factory Risk.fromJson(Map<String, dynamic> json) => Risk(
        score: json["score"],
    );

    Map<String, dynamic> toJson() => {
        "score": score,
    };
}

class Shipping {
    String? street1;
    String? country;

    Shipping({
        this.street1,
        this.country,
    });

    factory Shipping.fromJson(Map<String, dynamic> json) => Shipping(
        street1: json["street1"],
        country: json["country"],
    );

    Map<String, dynamic> toJson() => {
        "street1": street1,
        "country": country,
    };
}
