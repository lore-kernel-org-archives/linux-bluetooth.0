Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797506360;
	b=YLv3pszmLwhKIy9AwlObPRNSWT3vF7sSBLCsrXhzjHcpy7N3oteBhyLXjJ1enhp+RfCx
	 UsL2g0fsoolF2oKlcoed1JG02CosbNO01QxkS5ZFtNEAF0MqcjlZ4YGAd1y4smDPeKWbH
	 I6qZXoGggClxcrugF8NCS6Y82/AcmI630jO+4ZtbkXKuXWLhu7QMQr4TBxg2fQMiRZg75
	 KSdpgtYz7cPxyTfoCoCr3Fppd2wRI3KVLxZZYZUOVdQtLl+8EHf3exFoSdmQJ3RcDqEH/
	 syAgJRY22Fh0zuxkUv3JOMinaMkbny3LbmHaWEgtKTYzxku91HnpC1pRrK8EkqPhW4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506360;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=uKgd+DmENiVVVHE0dELQGd6u+ZZHP0ChTkhN3KbC3uM=;
	b=xVUQO1QwQcy19Ilfqu8yaqWq2gL2O0XBXFvw1goCR9CFePfrUJsjbHThrTkJjJ66Fr91
	 ANFJ4xjAZxKcckSaEONiAkl8tcuEiX57UCiEGuYxpZgyM1WY261qqtYc9zgr7o9ToOjbD
	 qxPGrbB1ESa3XyGjPEZYjiR7rfJkhVmR/flxNTDeZy87hM8HKKqRSBleduN8Lp4UF6rO2
	 JK7xlsRvKOz3bu+Hz25uc4CjTbII2iNzWz0/b8utERIkmDiNSGSb+PxzZLxr7UAEo8piU
	 nT+olAaEK1MnnU/zIH5xV3XNuQzJJelt1uNWhwx8LZ/stJhCaBWZ86bA8p0KSIOoSpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AwRKAEYX;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="o/xKtTVm";
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718A2606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 11:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 718A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=AwRKAEYX;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=o/xKtTVm
X-UUID: ad3bbcacfa0b11f1a7aecdb2598be72c-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:To:From; bh=uKgd+DmENiVVVHE0dELQGd6u+ZZHP0ChTkhN3KbC3uM=;
	b=AwRKAEYXubhsOZSUBgqGlYayrBven5TAMNMBih+ZuHWFZVCQ8JiyPyZwJvRVje6gc1DuJGmtDT//fIc/Na8qUc3LJJcc4+hEm55ZgJCSgN3yIzuJ8s3ZBBeQv+GEcweYfJi1ML2YlH4qlsfyS0XZrz2hBjGYV4X0iVuJJ6mjrOM=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:5e36f53e-6c7c-462d-9612-d0cd31e5333a,IP:0,U
	RL:12,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:12
X-CID-META: VersionHash:d36851b,CLOUDID:e6c971d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|160|836|865|888|898,TC
	:-5,Content:0|15|50|99,EDM:-3,IP:nil,URL:99|11|95|82|106|80|1,File:130|132
	|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:
	0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ad3bbcacfa0b11f1a7aecdb2598be72c-20261217
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 472095776; Thu, 17 Dec 2026 19:19:08 +0800
Received: from mtkmbs10n2.mediatek.inc (172.21.101.183) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:19:07 +0800
Received: from SG2PR04CU009.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 19:19:06 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gMSiK+0sVQ6j97F1HkIJGLPNWI/R5YM4Yppy5haxOkVhBudh8e0Z8XJJIfZ9HfRBymJ8zB2VZsXUR/SCHFPfCCoOUA1ibAxYngjCrESf1zd1R0n+bjsCqtfksgZ6iIA9tPOpZkV67SXOWMU2YIbglYoMSGbt+7+kPMTo3rXQku6uK/itO9dYh/KRcgxu/KJ9dLLqqzJ+DE4aJJZ/4Jq7jn3NJSTltL6+BxKYMSqK2R8ewzP63+3b0twWnCO+MCZaiIMA7hOWacqtsslh+7fAnyBpULIsHzU6Lvk5mtncr2NtaQv9v7aV0qBUKCMhCV6rEDNWT+BrEAnXsPiiWyr7rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uKgd+DmENiVVVHE0dELQGd6u+ZZHP0ChTkhN3KbC3uM=;
 b=JtlRuZOd/7y2MDGJV4lkTv9Qal5nokB+WLRXQSBSju9GwEiyvuAmgN4LC2J8WqE1zqvplcvexjXnOBwSwSgFfcZHtyRKukxTmTaqkAk6DGukR+nhoUT9Z0ae0lRhlhaJ3HMLXr0uQcEN0pjk+lQ1eyoDVjy96Q8YPrHoKQBSGOV6b/5bg2AxqLegGOJSD+NSnlTwE7a2a6CzqUpOVJy50IVG0aMV/LdZmz2Lb3AHNxODVIgVdlHa/QSZ2CkDfaLMuhaNgHCsDZKc/TQkdJhsUQ5nht89tup2nhc7ZRJFYhCQoDXBJpPlgqN4VGJlSrW6DahsUTlDPrS4aOIt3gLFcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uKgd+DmENiVVVHE0dELQGd6u+ZZHP0ChTkhN3KbC3uM=;
 b=o/xKtTVmIERVR5czbjnrPHR/OVrkG/DKkZVRMEm5ICapv4hvzkGGD8oJgKJVGalLs/vqX8XwWDKCPXe/T820y1RvR5rbYkMCNiCWbVmRH8eW0gdchgOGjCyupZvr8bWA3XfgtOofIQq3e0XcWSXuk+0sR1ZOxUjTIad8CEKOxlg=
Received: from SEZPR03MB8664.apcprd03.prod.outlook.com (2603:1096:101:225::8)
 by KUZPR03MB10195.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec
 2026 11:19:05 +0000
Received: from SEZPR03MB8664.apcprd03.prod.outlook.com
 ([fe80::9849:d39:242e:712a]) by SEZPR03MB8664.apcprd03.prod.outlook.com
 ([fe80::9849:d39:242e:712a%6]) with mapi id 15.21.0709.005; Thu, 17 Dec 2026
 11:19:04 +0000
From: =?utf-8?B?Q2hyaXMgTHUgKOmZuOeomuazkyk=?= <Chris.Lu@mediatek.com>
To: "luiz.dentz@gmail.com" <luiz.dentz@gmail.com>,
	"linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
Subject: Re: [v2,1/2] Bluetooth: btmtk: Move the UHW register helpers up
Thread-Topic: [v2,1/2] Bluetooth: btmtk: Move the UHW register helpers up
Thread-Index: AQHdjXLXC89304lBVUeL3Ek4S8zMOLdf18KAgAE+L4A=
Date: Thu, 17 Dec 2026 11:19:04 +0000
Message-ID: <730f54a60f6aabcb8c5ffd71e4f6ca8fecbc4872.camel@mediatek.com>
References: <20261216084352.1144819-1-chris.lu@mediatek.com>
	 <6b22af4b.3e00a709.65fd9.df88@mx.google.com>
	 <CABBYNZ+iUD=p5+GYdbsYkP6Vf+Vj+V7AGvciaR_gRX+pfZBj0A@mail.gmail.com>
In-Reply-To: <CABBYNZ+iUD=p5+GYdbsYkP6Vf+Vj+V7AGvciaR_gRX+pfZBj0A@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: SEZPR03MB8664:EE_|KUZPR03MB10195:EE_
x-ms-publictraffictype: Email
client-request-id: ee8b144b-2781-409a-9e40-e5b3ad90143c
request-id: 38308f22-b531-4c73-ec89-08df5c2f8f45
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|1800799024|366016|376014|56012099006|11063799006|4143699003|261009223027099003|261022105027099003|18002099003|22082099003|261026140227099003|261102123227099003|261026121527099003|261021130227099003|261022115727099003|261026130827099003|261026135527099003|261028144727099003|261022113327099003|261022075727099003|261021133027099003|261021121427099003|261021123027099003|10067099003|261021135927099003;
x-microsoft-antispam-message-info: sycOwTDHioOiM333QdqoUAdnMs9PARL4MGPpOjx2NTcTt9udmjiuPs61DqO12UnVG6P70R7F8NtYZz+1ZPcz+XXACWqUtYfJXu3xL/XM6XnD7R+J28HxH5AhNQ4oOiqzb2ShPPjjoqxzrIxUxFdfW9oPWuahfet44lmUJMrUvAkUQ9JM+igAB0KSL16J0ZvFKFFIszTCZvmn8DW2CjzTmv/D+oBxv0V65pImTuLSKwwqcNvSucPs+m7uHBZ9WFDXAwOpF9TGjEmO2j0LZGJN5Erl/SKtHJ4MnRBLBGfxFSIIB/Z1mFoMdqIQ+5Ov5bRgnxz9aMB9BXJEyECarr7V2W1SI1ZkItwmNlD3+Mpy3mBDakGdHIAvt5jjqGXFukd/W3w83Sw1TPskvung2ku0E4KcNRxtbgKrnFTljvnLjuyNTjP4kSWuXZ0D0EbJPG0QbuuVmDa3gH7x8jLTh86QmB7Ha2N6QpNQPlYqkAMFyUizpME/PHOl361loPyAlCkgmXKu3GXDaj7UZtSOUhCFUO/t9Jdqn5PEACSlYYz7GQsM0pC4BbGkTKHK5G7qFlzk6M/oEoGWo5sx8T9SdZlUBA0zEx3f7O0EaiRDicgi2as=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(261022105027099003)(18002099003)(22082099003)(261026140227099003)(261102123227099003)(261026121527099003)(261021130227099003)(261022115727099003)(261026130827099003)(261026135527099003)(261028144727099003)(261022113327099003)(261022075727099003)(261021133027099003)(261021121427099003)(261021123027099003)(10067099003)(261021135927099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?RmlBSUtHZFVHVFNOb29YNGpxSldPekxBbWVuT3dpdWxZWTFpWnpDai9qbmpX?=
 =?utf-8?B?RjFYaEovazZWcDB0MlowWXBGMnI3WEkvY0JBSVZiUEN6YkFtbXRhcys3RThq?=
 =?utf-8?B?aVpEbHFEclJQazVBcWZjNytDOWd0ZFhFN25MYVFmcG1wajZVV20ycVdRai9L?=
 =?utf-8?B?TmdvWDBIZXFvQUNtM1BaMGtTbzY0OXFsRndabkdrOUJHZWgxY05CeXk4UmFp?=
 =?utf-8?B?RysxN1I4YnNoNHh5ZCsyb2RwWklvZ3Naa3VwcFVvdDdWUEhiTi9tbjAyWDVK?=
 =?utf-8?B?aU9BaXgzTE1UK0lWTEtIQnprRi9FUks3Vm91VzJ1UmJ0NnZuVXlxVk51eE9S?=
 =?utf-8?B?b3I4a0IzcVNJVWtCUSs0TWFpWmRXNEFLNy9IYXhrOSswWDBGZ0o1SUJROTVo?=
 =?utf-8?B?TVluS012RnZzSHZ5WVZIWjIzTWRYT1V6b3d4bG96MnJ3bDQ1Y0paWTNXVkEx?=
 =?utf-8?B?QmliQlJKU09yNFl2RjZjWHlLam5leE5WVUlBY09PZ24wNGZyLzZlVnV4VzVK?=
 =?utf-8?B?c2RxWGRKNC95Y2VWcUpmUm1pdU5pNGxLdU9jQkVkQ3RZb2JsRnU4RTZmQkM3?=
 =?utf-8?B?b2xFa3JPRDEzaUNHZ25rcktyOXpndEhhWkdYVlk2Rzc2OG1vOHh2UVd4STls?=
 =?utf-8?B?U2R1MjlZb0NKTU5mZzRDM2U3U0RFN2V2d1VJTFVwVzhJbkhiRG9MM0JlbDI2?=
 =?utf-8?B?c0dNaEg4Q0Y4NUNKZ1JtMEtkcUhEN3g4TEFZem9VWTZGTmtYWGoxREVjNy8v?=
 =?utf-8?B?bGl2UU4vVGFDRkt0elBXZDh6eGJCb3hNRm1vd2pTcVovdUZNb1NWRFRTaTVa?=
 =?utf-8?B?a0xLZ2NEdndjWENzR3NOYk5yWUpWWVc0Qnd1ZlFpZ0orNmExdCs1UFcwYzZ2?=
 =?utf-8?B?ZFB6M0pyUEN6czB5WGFGSVJPbjZDV0xHaGtCSFllTldxZGpKQmZpWThZVFlX?=
 =?utf-8?B?cEpPT05vQm5GWWx3Nzg5MksxTHJGQkk5UVhFVUdOR2NYRFRNdThieVZ5Y2lh?=
 =?utf-8?B?eFduZWJZU1FSUjdXV3BFcVpBbFZCVFBsZi9IcFF3L1FUa3h6TElJSHYzeE5y?=
 =?utf-8?B?WlRPTkxTTE9hZ0hXOGFrNWZ4bGxMS3VTcEswbGJCb1VjR0t3a3R3U083QldI?=
 =?utf-8?B?UWxkZTRTMWdWaWJqWWdtb21VRnVoVkxtdkxwYWVzaWx2RjBrakw5amFtU3F1?=
 =?utf-8?B?TERzRmczbXh2SnZ2VHpmelFFWWlmeVlyWXRCM3g0Z3FiMTExZGM4WTdCN3dO?=
 =?utf-8?B?cFpGM1ZyLzNkQTcvdEVybU1MOUVKU0d4VjM4azNnYStMOXI2S1c2Q2xiN2k5?=
 =?utf-8?B?OWhXc2tQODk3czl0bWMvN250VFRpM201V3dYZEZxTXRqaFdlUnNBUG1sVjZa?=
 =?utf-8?B?SVBXK0pOeS9iMWw3K0hvSlQzMzA5cktrTlE5Ky9VR3VqUnV5ek52TTBTekJw?=
 =?utf-8?B?eCtDSFdKN05qaXBIV3MyWkZkVUFLaHhXc2IrSFo0bnpWOEptcTVvakQrU2pL?=
 =?utf-8?B?dkxPUitTKzAwOGVoendPbENDZHhFdVlyeHBWVjFTdnhFYjdtMzlzOUJPTEF4?=
 =?utf-8?B?Rm5FYkE2aUFqbEsxTTVuTjNaWGV1NVZ5djNsRFIxWUc4OFFtb3ppNmtRQ3Zz?=
 =?utf-8?B?VlJGTVRyL01kdWlqQ2ZVNURPajNxc09wMEE3azE4ajloZlhUaEdXRGRyYVhw?=
 =?utf-8?B?ei9jRmZtUzdFYXpXUWtNcG5CT01YcTBTWWxQTnMxRENiRWJ6WFpuVW9pQkpy?=
 =?utf-8?B?L2JnaW0zT2JwMFBZNG1aSlFqeUZiM2IvOExsUWxIWVdSWC9DcFhJSlFaV3ow?=
 =?utf-8?B?SWgxeGZCeFl5dUY2RnRFN3NXZVdWT3ZZUjFBSGt6ckdvbjB6VGFxdU5FTFda?=
 =?utf-8?B?ZmNVcHBFYnNxbElJZnJVbjJoMWNqMmZYMTRyQ0dPNitIOHlDRXVSb01GY2NJ?=
 =?utf-8?B?RVlObWhzLzlNeGl0dkd5QU5NOFBRUUlPdVZhOWNwem9YQUFDOU1tOXR5TWVj?=
 =?utf-8?B?OTIyNW9EckxGanV2OFdXMjBGV0d4Zm5INHdBUlQ1aXRWTGd6VjZTWUVMbmow?=
 =?utf-8?B?VDVuRGNDbDZJdmM5WGFXRHJVNG1GbHdRblNuQW04K0lLYVg2c2JhV3FnYkg2?=
 =?utf-8?B?WGxXL0JVTU9TaUJqTGcwNCtrNHRnam41NHc3RE13dGlTUGxqUjF6YVZVejhE?=
 =?utf-8?B?a2pkME9zbE5GeWxGTzVxS0VvTjNRMjAzd3Y5NVJzVmlLTXl0YlFUY2wyVFVt?=
 =?utf-8?B?dTFWSEFyTDZXakl2bHNCV1U4ZHhuK09VZzVWSjliY1ZNb3ZCS1dNMmxIWTlj?=
 =?utf-8?B?a2Z6YmZIb1RBNTMrbEl5R3lybndxdG12dkhMT0ZPLzRKZGdVVkl3dz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <870AA4F73ABB1E4E88939CA3AD7BAA87@apcprd03.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RMJZ0IQqrDa52QT4DRqJ+v5udBBt5eCLBrYdQT/FmtXkRhFerbBcABX1GdA3aLeUzrjQamI8+G3dsEOjqYiLqWGe5pHj7d/tFlFRYl8LcuLIxdIwOO/bpp+TVZA/PP8M8VmEh8ND/OVEIjfNFfWI45ImnIkVUFLvKQ289H8N74FKNHu2/r6f/9OVYHQ3lTykJchgC+yHzn/ESajHDQ3pR54Qw61MGOQSZcmB9+j85bUI8rqQ9tVIF5KEbw0QIEaSuUYRl1FuxY7rV87L9050OOgDTZO2qJ3hBVVFqGrVH5REan/3LLNGkIe2JWYlYwhJFKy/qJyNVy7AHvM5LVWNEg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR03MB8664.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 38308f22-b531-4c73-ec89-08df5c2f8f45
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 11:19:04.6658
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: syvaGasz2XpAk2CPqK/Iqobrjc+gki24n2GWcDzgZ6uKxTCkHbOA6S9LKkDUOJ6jhPu1Ik9mOr/96r+GqGrCnQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUZPR03MB10195

SGkgTHVpeiwKCk9uIFdlZCwgMjAyNi0xMi0xNiBhdCAxMToyMCAtMDUwMCwgTHVpeiBBdWd1c3Rv
IHZvbiBEZW50eiB3cm90ZToKPiBIaSBDaHJpcywKPiAKPiBPbiBXZWQsIERlYyAxNiwgMjAyNiBh
dCAxMDozNOKAr0FNIDxibHVlei50ZXN0LmJvdEBnbWFpbC5jb20+IHdyb3RlOgo+ID4gCj4gPiBU
aGlzIGlzIGF1dG9tYXRlZCBlbWFpbCBhbmQgcGxlYXNlIGRvIG5vdCByZXBseSB0byB0aGlzIGVt
YWlsIQo+ID4gCj4gPiBEZWFyIHN1Ym1pdHRlciwKPiA+IAo+ID4gVGhhbmsgeW91IGZvciBzdWJt
aXR0aW5nIHRoZSBwYXRjaGVzIHRvIHRoZSBsaW51eCBibHVldG9vdGggbWFpbGluZwo+ID4gbGlz
dC4KPiA+IFRoaXMgaXMgYSBDSSB0ZXN0IHJlc3VsdHMgd2l0aCB5b3VyIHBhdGNoIHNlcmllczoK
PiA+IFBXCj4gPiBMaW5rOmh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwczovL3BhdGNo
d29yay5rZXJuZWwub3JnL3NlcmllCj4gPiBzLzEyNDUxNDMvX187ISFDVFJOS0E5d01nMEFSYnch
bmxScktHQkxqRi0KPiA+IHBMbmt2UkhPc28xTzJqTExEenNVaGZFS19fYmhkNXZwUG1KN1VFdGx5
LTZtdjh4Y3BSRXNQOTZvSldrQ0dTWmYtCj4gPiBCUHRCeGx3JMKgCj4gPiAKPiA+IC0tLVRlc3Qg
cmVzdWx0LS0tCj4gPiAKPiA+IFRlc3QgU3VtbWFyeToKPiA+IENoZWNrUGF0Y2jCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBQQVNTwqDCoMKgwqDCoCAxLjg5IHNlY29uZHMK
PiA+IFZlcmlmeUZpeGVzwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFBBU1PC
oMKgwqDCoMKgIDAuMTAgc2Vjb25kcwo+ID4gVmVyaWZ5U2lnbmVkb2ZmwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoCBQQVNTwqDCoMKgwqDCoCAwLjA5IHNlY29uZHMKPiA+IEdpdExpbnTCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBQQVNTwqDCoMKgwqDCoCAw
LjUyIHNlY29uZHMKPiA+IFN1YmplY3RQcmVmaXjCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCBQQVNTwqDCoMKgwqDCoCAwLjE5IHNlY29uZHMKPiA+IEJ1aWxkS2VybmVswqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFBBU1PCoMKgwqDCoMKgIDIzLjM1IHNlY29uZHMK
PiA+IENoZWNrQWxsV2FybmluZ8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgUEFTU8KgwqDC
oMKgwqAgMjYuODEgc2Vjb25kcwo+ID4gQ2hlY2tTcGFyc2XCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqAgUEFTU8KgwqDCoMKgwqAgMjguOTkgc2Vjb25kcwo+ID4gQnVpbGRLZXJu
ZWwzMsKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFBBU1PCoMKgwqDCoMKgIDIzLjU0
IHNlY29uZHMKPiA+IENoZWNrS2VybmVsTExWTcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAg
UEFTU8KgwqDCoMKgwqAgMjYuMTggc2Vjb25kcwo+ID4gVGVzdFJ1bm5lclNldHVwwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoCBQQVNTwqDCoMKgwqDCoCA1NTUuNDIgc2Vjb25kcwo+ID4gSW5j
cmVtZW50YWxCdWlsZMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIFBBU1PCoMKgwqDCoMKgIDI0
LjkzIHNlY29uZHMKPiA+IAo+ID4gCj4gPiAKPiA+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMv
X19odHRwczovL2dpdGh1Yi5jb20vYmx1ZXovYmx1ZXRvb3RoLW5leHQvcHVsbC8xMzg5X187ISFD
VFJOS0E5d01nMEFSYnchbmxScktHQkxqRi1wTG5rdlJIT3NvMU8yakxMRHpzVWhmRUtfX2JoZDV2
cFBtSjdVRXRseS02bXY4eGNwUkVzUDk2b0pXa0NHU1pmLUxGVWd5N3MkCj4gPiDCoAo+ID4gCj4g
PiAtLS0KPiA+IFJlZ2FyZHMsCj4gPiBMaW51eCBCbHVldG9vdGgKPiAKPiBTYXNoaWtvIGZsYWdn
ZWQgMSBwcm9ibGVtOgo+IAo+IGh0dHBzOi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwczovL3Nh
c2hpa28uZGV2LyovcGF0Y2hzZXQvMjAyNjEyMTYwODQzNTIuMTE0NDgxOS0xLWNocmlzLmx1KjQw
bWVkaWF0ZWsuY29tX187SXlVISFDVFJOS0E5d01nMEFSYnchbmxScktHQkxqRi1wTG5rdlJIT3Nv
MU8yakxMRHpzVWhmRUtfX2JoZDV2cFBtSjdVRXRseS02bXY4eGNwUkVzUDk2b0pXa0NHU1pmLUtM
LWV1cDQkCj4gwqAKPiAKClNoYXNoaWtvIHJldmlldyBpcyByaWdodCBhYm91dCB0aGUgbmV3IGJ1
bGsgZG93bmxvYWQgcGF0aDogdGhlClVSQnMgaXQgc3VibWl0cyBmcm9tIHRoZSBzZXR1cCBjYWxs
YmFjayBhcmUgbm90IG9uIGFueSBhbmNob3IsIGFuZApzZXR1cCBydW5zIG9uIHRoZSBub24tZnJl
ZXphYmxlIHJlcV93b3JrcXVldWUsIHNvIGhjaV9zdXNwZW5kX2RldigpCmRvZXMgbm90IHdhaXQg
Zm9yIGl0LiBBIHN5c3RlbSBzdXNwZW5kIGNhbiBydW4gd2hpbGUgYSB0cmFuc2ZlciBpcyBpbgpm
bGlnaHQsIGFuZCBidHVzYl9zdXNwZW5kKCkgY2Fubm90IGtpbGwgaXQgb3Igc3RvcCBhIG5ldyBv
bmUuCgpJIHdpbGwgYWRkcmVzcyB0aGlzIGluIHYzIHdpdGggYW4gYWRkaXRpb25hbCBwYXRjaCB0
aGF0IGtlZXBzIHRoZXNlCnRyYW5zZmVycyBvbiBhbiBhbmNob3IgcHJpdmF0ZSB0byBidG10aywg
d2hpY2ggYnRtdGtfdXNiX3N1c3BlbmQoKQpwb2lzb25zLiBJdCBpcyBjb25maW5lZCB0byBidG10
ayBhbmQgZG9lcyBub3QgdG91Y2ggYnR1c2IuCgpUaGFua3MsCkNocmlzCgo=
