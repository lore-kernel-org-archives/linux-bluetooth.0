Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798235873;
	b=lK7kU1LsRNDSVGtpwnoRAlbIuLCX2t4UvEe0Po9DmuK8Ul/51jwdyUCKVPq3GFVDYq6+
	 lnZht/4gJg3G0DQLKdogjMRmEu3pI/TsLuaaoKTfDPVuxOKVFl5C+UHKZX1XOre/rLSJM
	 XEHeS2dfFd5q+Lzi4Z4Imn2ZzsBzi+SXBJQADl5tpaIc7Hch9eXoedHv1uCnQOHq6AioH
	 gXb9bjjiUqbuzkFMmhVqQnyhhMrmaTu26/z63yz7lcZRgLGGpZJsDQINW6Hs1cWAbJCxa
	 /1Hrfbh3c0Kw8Oau2BcwhTtYFIUNfXOEjbGj5skWoGLps4NNqIaNtiz/anF/uj7u3WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235873;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bcvNpOS9DhIML5Ze5PPd0140G3pbGYAUx7e1Ahm9xzI=;
	b=Qfr620nS2I39Eqnvv0woOPJS9+o2KJQno+LN5Csiafcrn5jGmhyVz0erGQl+3n3y//4t
	 cJ2KGG5bfwlfRa6MAcPOGH+EId8CLn6WvB2REeqYx7Aqh1Ikdb5+5xhunjyEySfBIcLiC
	 44rH2SoCFqI3jD93aLddfHO5f/QtW2uuLJb1PwrbSrFt/Jno8AlP+Fo4lP6HDiT3yHyB3
	 T1MRzpCCq+5XZMy0u+o6DZNCXT0dBH/cIUCyXzJzZiDUFZ5FV9rdJmXUg1vJVxV5szv+n
	 TP1WZF8VN399/M3+LJwlrNadeKA411/wlJZFd4z6+OfLWxzDytpk8L0HQEJrRmTlyBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arescorporation.com;
	spf=pass smtp.mailfrom=arescorporation.com;
	dkim=pass header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=ziA8nQri;
	arc=pass header.oldest-pass=0 smtp.remote-ip=23.103.208.70
Received: from USG02-BN3-obe.outbound.protection.office365.us (mail-bn3usg02on0070.outbound.protection.office365.us [23.103.208.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B70606A31A;
	Fri, 25 Dec 2026 21:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72B70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arescorporation.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arescorporation.com header.i=@arescorporation.com header.a=rsa-sha256 header.s=selector1 header.b=ziA8nQri
ARC-Seal: i=1; a=rsa-sha256; s=arcselector5401; d=microsoft.com; cv=none;
 b=VpbJoQaZLXK6XAQps154hPQ1nylXXjSN1MALXaIfpCOq4OIjVWz60AhvMqdSrL3lc37iyupR72S+MhiN4MarSbSAsxLbZlC78da5OnRufGcYvJdiEsWBXb1lo+Pw2otIIq3sDoqMzP2SISU/eyZP7613taSJ1yJhakO9zKHHbIhPhOBaCXonAzLmd9vMdbWZkvFj14Amw6gIgH7k3YgZjVmdT7RN7R5AUQxm+iFPqQj/fddB2vsNsbIeZn6vSToPbeJOiaYYkWgF5PPEf/gMMkEb0k9Tek41jPcc/G8rXLPnYW3A3iVp13m2qVw7XRYRoSSZFfzY+tdsV7Vh2/rBgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector5401;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bcvNpOS9DhIML5Ze5PPd0140G3pbGYAUx7e1Ahm9xzI=;
 b=rWc1sxIeJBRFxwo2f5+5S6NQfhR9ZI1ntq73PBiam/v34oNrPmdIT10dozwTMRajPjsDU+RXjmRLzfVQADadMgAq72NLmYlrMNq89NsVz9HOcxCnOKL8QyXqyA6YZKiQwrigHcLTsyaTTjl9vFLrxK6iFTFrLDErJCGYq6eoCrq/y683n0ZH5HpAkgH4TWi1+ooTEL5Z/uLQRCBSWWqZbI5ROAU9rn0dtIM+aEPIDQmZQYjJ45AIz1vvmyckFB/fd0jjv310KaxMI6NvpWxuAupb1foZPkEQ8BZSyzV4wIsgvp/t2FAy4u+EFbKAiafzw8/c6mFQB+FDE852c1FzPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arescorporation.com; dmarc=pass action=none
 header.from=arescorporation.com; dkim=pass header.d=arescorporation.com;
 arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arescorporation.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bcvNpOS9DhIML5Ze5PPd0140G3pbGYAUx7e1Ahm9xzI=;
 b=ziA8nQriJfMe1e+jecSNlILxVEbd2686jODLAc9ipTV5ptlHLbk88ymQQ0zysUYGZHob4RPU8Oa9TFW8cWre7NjbqX0Jm5uRmG+Exos2EhusZeFdzcFPu9wm0Xlep20TXd87k2S7b6+Qy8GX5XWhsShv3MIW8X3Pb78QpVCLmgJXtBYbgH5d+55hzhouBuFFVod3AaWpD9vMeFgKOhqfRQhP4hQ3bplvvzjW9I4lCuWfvSGZia6pnAa8cmq3z3spLgLDSNLLTK3wT6sgMghFq+zHJNvrdJXkMDuGawIebYquYAHc9RilhTrhY0nw8KaBPKXkE6D/+8uMgk7PSjFcDQ==
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:18f::12)
 by BN2P110MB1044.NAMP110.PROD.OUTLOOK.COM (2001:489a:200:169::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.22; Fri, 25 Dec
 2026 21:57:38 +0000
Received: from PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f]) by PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
 ([fe80::b13:b5ad:6cef:718f%4]) with mapi id 15.21.0709.020; Fri, 25 Dec 2026
 21:57:37 +0000
From: Daniel Owens <dowens@arescorporation.com>
To: "netdev-bot+sinfo@kernel.org" <netdev-bot+sinfo@kernel.org>
CC: "marcel@holtmann.org" <marcel@holtmann.org>, "luiz.dentz@gmail.com"
	<luiz.dentz@gmail.com>, "linux-bluetooth@vger.kernel.org"
	<linux-bluetooth@vger.kernel.org>, "netdev@vger.kernel.org"
	<netdev@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [EXTERNAL] Re: [PATCH] Bluetooth: SMP: reject out-of-order
 Pairing Confirm in SC mode
Thread-Topic: [EXTERNAL] Re: [PATCH] Bluetooth: SMP: reject out-of-order
 Pairing Confirm in SC mode
Thread-Index: Ad2UuaNMsR+gyGVoS5WIvzYYzIj0PgAAOmcAAAAQEkA=
Date: Fri, 25 Dec 2026 21:57:37 +0000
Message-ID:
 <PH1P110MB13634F8F7B5DA06C512512FEDA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References:
 <PH1P110MB1363ED7015408FF732B405E6DA25A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
 <179823568450.3287.1550399226875306723@kernel.org>
In-Reply-To: <179823568450.3287.1550399226875306723@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=arescorporation.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH1P110MB1363:EE_|BN2P110MB1044:EE_
x-ms-office365-filtering-correlation-id: a8a1c8ca-2bde-4b24-667b-08df62d216f7
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam:
 BCL:0;ARA:13230040|261223233116899003|1800799024|23010399003|366016|41320700013|22082099003|260925021311599003|261026121527099003|261021121427099003|18002099003|38070700021|10067099003|261026140227099003|261102123227099003|260925022911599003|260925021911599003|261022075727099003|261022113327099003|261028144727099003|261022105027099003|261021135927099003|261009223027099003|6133799003|4143699003|56012099006;
x-microsoft-antispam-message-info:
 LG8iGM/kBx4wfe+ibMCmvXEMFmdKY7jpAnN04Uh2d6958DkZypq/Zm23xjlpFxsOSV4640zGprS3KSPx3ieKtEhQfEirMzSr0iWNX4BlhOyY2+IGMyc/f7Iu7DQK/hbB1IK5JIXGTR1VURcQCrwQsUL9mHGGme/pSxZIOMSa97ltiufr9OPiVMHaHPurHhaEMop2zg/RXDF65KrMtbQ9t1J0ZvBVZWLZKhWdEx/HtNKdpSZzvDhBRxpkW4TTsBv/2XNjYTJ/oB3EQzoSNgQb0VP3A3Fxv/TnxK2o0JVgaDsDNHJaGnjL6yG45rHskovkG3rlgVi/TlLHc/JvIRxKzOvLEwqyb69yxBYOV8wmaMdNb8qWzz68q2Fcg5pwEXy/WkRG5uCVZZb3XOjFJhv1Aa8klovixBrHrTul1LoEQUQbETJDLuRz8i7o0frg5aBpDzqVtyBlPUBCYV/NSUkVSuJC9r/XpORd4XLwdCkbn2JpFHE7r9YfMikm4yUI9zfQFvOAtDrQmQ2AxE6bDV06XJZOuIGNVPZ/hmvnThZFG6SgQkzwCRZpTMMu7CVfWqy4wl4I/bD1T7vGLCoyKAF3/aNyZ8boaU+WOI4ekwLGvWJfv1XaqBX3A0yS69nSmlp3MBYjSkHFERjK5XPNN4OYDWPDZFjgdP03kZ37bj54hLQ=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(41320700013)(22082099003)(260925021311599003)(261026121527099003)(261021121427099003)(18002099003)(38070700021)(10067099003)(261026140227099003)(261102123227099003)(260925022911599003)(260925021911599003)(261022075727099003)(261022113327099003)(261028144727099003)(261022105027099003)(261021135927099003)(261009223027099003)(6133799003)(4143699003)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?M2hIWXBnK25zYitYaytoSU1hV1d2dmx1U1ArOG1LQWpPbmQ4bksrQVZ6eXBp?=
 =?utf-8?B?R0YxK1QzaVlXT3VIQ1p5Y2xYWVJGY1JzMkI4bDhESGxqekxyQVpNN2Y1Q0Nv?=
 =?utf-8?B?WnQrZkZWb20vc0ZUTTJUanJnUFZHSFhFcHpadU9JTS8rbWxrTGtiL3dtalRL?=
 =?utf-8?B?QWtGTHdETkl1R3JQV09wUXJpaUtrTlFpdXFoeUJTN2NxUnBpY003UlJaZjFB?=
 =?utf-8?B?dkViL3BHam91VkY1VmFGbDZrK0ljRUNZOThEMXZpbWEzbVdhM2dkRCtyYmh5?=
 =?utf-8?B?OVJYWStpZTk0ZGRIcW4vUXFrSllPNXhHb1RZNmlaallsVjFlUGdqRmNHb09w?=
 =?utf-8?B?blJoVmNCOVpSQVVKTWw5QVNPWDFPRGJsekZlRCs1T2dNcE1jdzBwK1N2Njly?=
 =?utf-8?B?VW05VWgvNHhGK20vSGVNdVdsS2VIdUUvUVE4WUo5cytaVEs1Nm00eGZaMEM2?=
 =?utf-8?B?a2VVd3ZPL2F6MHB0YVZpcDVPcGx3UWEvK0hld1dHSGFJR1RKRnZ5cmhkZkNQ?=
 =?utf-8?B?YmtsQjBOR0UweVJyalVSNi9DRXZuSnMreHlLU2NsMnpGMjdFZmZMRGJldDdR?=
 =?utf-8?B?YXRQL1UrNlhmcVBoekd1c3FCT1F2WmdaNlc4NGNvbTBUcFZIRllNTHI2cngz?=
 =?utf-8?B?emxzR08xTkpxbUcrL1BnUnNEdW80MWJoRnh4N1dKbmhMZTRHeUIxcXdhUjM5?=
 =?utf-8?B?OTB2NzZMZ2pXU2tFdHg1VWFoS3BPN3NlUEF0SFVuWWxrbHRyaGRuSmZlS0RC?=
 =?utf-8?B?T3B2RHRhVkg3M2NhYkV0ZHkvUU9qN21JckZRbUVNcVhLdm43YVg1WVNlN01m?=
 =?utf-8?B?ZU1MMlZjc1NnTHpib1FOZzR3ZmhsdUpyY3k0T1FjRXduNFdPTHRBZFN3cFRz?=
 =?utf-8?B?UVd0VDFhQkZTbDhuczdud2M5K25DWEVSME1GQ3VqNkV1cFpFWGg0dXF0VXc2?=
 =?utf-8?B?cVVFWDd1bktkRkF0RC90cStveU40RFltRkZ3dFBoaHlHdlhkckRNOWthMFpz?=
 =?utf-8?B?MU1YMkNvYkMvZ2krbjJ4YnpkVW0vM2ZXaTdrMHJEUGNsOVNVSEJzczY3cGRk?=
 =?utf-8?B?ZU1DQXFkMDZZbWFOb3RiUnVDR1IwdkRzT0ZSNDBhSmJoTG1FQThmZDlYS0NP?=
 =?utf-8?B?Q3JKdUFrd0ZUTU53b0haWWs0MUozMGRrSUxhZVNsbmRuY1hUNzk2N0NUMmZE?=
 =?utf-8?B?V3BRaWFKa0pBWFdZNTZyK0NycjVDd2VubFJwUTFVTWRldndaQk02QUFGMkxx?=
 =?utf-8?B?MldMdjBicHZPa0NVQS9HTmhyWEJteVdteUJKV2llMmJvZGVtU21YdVg3V1Zp?=
 =?utf-8?B?NFpERDdldGVrdjRYNnBoRVpiMjk4cEQ1T3lqdHlIVTNuYlZXeW9aQ011NEp3?=
 =?utf-8?B?N1EzOS9wUldkWWxoV0xhMzNFdEpud2llcHVPeC80RUZBNzlLcFlxVFd5ZHlF?=
 =?utf-8?B?aDJWYkI2czNyUzhoemdQdVJsV05MR0ZlSG1TdFdNR0l4b1hEMTgzS0l2MnFr?=
 =?utf-8?B?VEtxNFVHZGtsUGFremo2akR6MWc4YW9ER295VWVOT21ZMktvbkRNOWxFRi9Y?=
 =?utf-8?B?UVBvZ0s5M0Z2eWhpbm1jalgrUTdHSVpnZW9xVWRsRzlsK0tDYy9VRnFqQUt4?=
 =?utf-8?B?Z3pxR2VxbjY2bi9URVJlS1hmMDdVTW9qME90NUpjUlVRVFBtRnViY0xFSzFu?=
 =?utf-8?B?MG1nWUJYTDVmOWJtZExBMEQrMWJOQW94NmhWN3U4Q2JFT1NENWIrT3diajE2?=
 =?utf-8?B?YnlSQXVabVdVTUZJMFVrcWxqeFVpODdmcGlZeEtPdzdaK1VKV2lsVXVQSnRU?=
 =?utf-8?B?TWI4Y1FxRisxSnIxY3VTbi9RT1FSUEYyYThaQkFwejhYd0dwaXkrMW1ISW4x?=
 =?utf-8?B?WkswU2x4Z2xsbWNaa2ZzWEQ0VmFtVWlaVVdZQXcrdEFNL21SdXRzUy9jQzhi?=
 =?utf-8?B?Tk56MU1kZHFIWGMzOHhpL3ZiNFhtTEdRWkV6c3lzR0h3TnBQMXdlUXp6alNl?=
 =?utf-8?B?cnZ5ajR2d1NyMWV3TVd5VnVVanR1TEhsdVV5MlhxQzVQVTBRa0xmbXlwL3pB?=
 =?utf-8?B?eWhLL240WEhEb3REWUE2MVNMYkd5S25UL1RSQno1WlNKMGJ3N1VwZ3d6YmVQ?=
 =?utf-8?B?OUpGemFvM1NQR1F3TWplOWorU2VlRFZPOFdKcFY2T1VVOE1aYU1ZbXJEcTRs?=
 =?utf-8?B?djNLNzVLL2ZPem85NjB1TVBlRDRoTTRHaFdzYW1neHlPWjlqTVVWMVdYNzB5?=
 =?utf-8?B?TE5QSmxqQjEwUzMvVFdVR2Joa2NRPT0=?=
Content-Type: text/plain; charset="utf-8"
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
X-OriginatorOrg: arescorporation.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: a8a1c8ca-2bde-4b24-667b-08df62d216f7
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 21:57:37.7079
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 8fb73d9b-8318-4520-b9be-149aab393ed5
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN2P110MB1044

SGksDQoNClRvIHByb3ZpZGUgdGhlIHJlcXVlc3RlZCBjb250ZXh0IGZvciByZXZpZXdlcnM6DQoN
Ci0gRGlzY292ZXJ5IG1ldGhvZDogRm91bmQgdmlhIG1hbnVhbCBjb2RlIHJldmlldyAvIHN0YXRp
YyBzZWN1cml0eQ0KICBhbmFseXNpcyBvZiB0aGUgQmx1ZXRvb3RoIExFIFNNUCByZXNwb25kZXIg
c3RhdGUgbWFjaGluZSBpbg0KICBuZXQvYmx1ZXRvb3RoL3NtcC5jIGFjcm9zcyBMaW51eCA2LjEg
dGhyb3VnaCA3LjQuDQoNCi0gUnVudGltZSB2ZXJpZmljYXRpb246IFRyaWdnZXJlZCBhbmQgdmVy
aWZpZWQgYXQgcnVudGltZSBpbiBhIFFFTVUNCiAgdGVzdCBlbnZpcm9ubWVudCB3aXRoIEtBU0FO
IGVuYWJsZWQgYnkgZXhlcmNpc2luZyBhIHJlc3BvbmRlciBMRQ0KICBjb25uZWN0aW9uIHRocm91
Z2ggc21wX2NtZF9wYWlyaW5nX3JlcSgpIChuZWdvdGlhdGluZyBTTVBfRkxBR19TQz0xKQ0KICBm
b2xsb3dlZCBieSBhbiBvdXQtb2Ytb3JkZXIgc21wX2NtZF9wYWlyaW5nX2NvbmZpcm0oKSBiZWZv
cmUgYW55DQogIFNNUF9DTURfUFVCTElDX0tFWSB3YXMgZXhjaGFuZ2VkOg0KDQogIFsgICAxMS42
NDU0MzZdIFNNUF9TQ0RPV05HUkFERV9SRVE6IHNtcF9jbWRfcGFpcmluZ19yZXEoKSByZXR1cm5l
ZCAwLCBTTVBfRkxBR19TQz0xIFNNUF9GTEFHX1JFTU9URV9QSz0wIChub3cgd2FpdGluZyBmb3Ig
UHVibGljIEtleSkNCiAgWyAgIDExLjY0NjIyNV0gU01QX1NDRE9XTkdSQURFOiBzZW5kaW5nIE9V
VC1PRi1PUkRFUiBQYWlyaW5nIENvbmZpcm0gKHJlYWwgUHVibGljIEtleSBuZXZlciBzZW50KQ0K
ICBbICAgMTEuNjQ5Mjc5XSBTTVBfU0NET1dOR1JBREVfQ09ORklSTTogc21wX2NtZF9wYWlyaW5n
X2NvbmZpcm0oKSByZXR1cm5lZCAwLCBTTVBfRkxBR19TQyBub3cgMA0KDQogIFdpdGggdGhpcyBw
YXRjaCBhcHBsaWVkLCBzbXBfY21kX3BhaXJpbmdfY29uZmlybSgpIHJlamVjdHMgdGhlDQogIG91
dC1vZi1vcmRlciBQRFUgd2l0aCBTTVBfVU5TUEVDSUZJRUQgaW5zdGVhZCBvZiBjbGVhcmluZyBT
TVBfRkxBR19TQw0KICBhbmQgZG93bmdyYWRpbmcgdG8gbGVnYWN5IEp1c3QgV29ya3MuDQoNCkJl
c3QgcmVnYXJkcywNCg0KRGFuaWVsIE93ZW5zwqB8wqBMZWFkIEN5YmVyc2VjdXJpdHkgUHJvZmVz
c2lvbmFsDQpBUkVTIENvcnBvcmF0aW9uDQo4NDQ0IFdlc3RwYXJrIERyaXZlLCBTdWl0ZSA4MDAs
IE1jTGVhbiwgVkEgMjIxMDINCk86IDg1OC0zOTctODE4NCB8wqAgTTogODU4LTM5Ny04MTg0IHzC
oGRvd2Vuc0BhcmVzY29ycG9yYXRpb24uY29tDQrCoA0KQ3JlYXRpbmcgT3Bwb3J0dW5pdGllcyBU
aHJvdWdoIFJpc2sgSW5zaWdodA0KwqANCnd3dy5hcmVzY29ycG9yYXRpb24uY29tDQoNCi0tLS0t
T3JpZ2luYWwgTWVzc2FnZS0tLS0tDQpGcm9tOiBuZXRkZXYtYm90K3NpbmZvQGtlcm5lbC5vcmcg
PG5ldGRldi1ib3Qrc2luZm9Aa2VybmVsLm9yZz4gDQpTZW50OiAyNSBEZWNlbWJlciAyMDI2IDE2
OjU1DQpUbzogRGFuaWVsIE93ZW5zIDxkb3dlbnNAYXJlc2NvcnBvcmF0aW9uLmNvbT4NCkNjOiBt
YXJjZWxAaG9sdG1hbm4ub3JnOyBsdWl6LmRlbnR6QGdtYWlsLmNvbTsgbGludXgtYmx1ZXRvb3Ro
QHZnZXIua2VybmVsLm9yZzsgbmV0ZGV2QHZnZXIua2VybmVsLm9yZzsgc3RhYmxlQHZnZXIua2Vy
bmVsLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVsLm9yZw0KU3ViamVjdDogW0VYVEVSTkFM
XSBSZTogW1BBVENIXSBCbHVldG9vdGg6IFNNUDogcmVqZWN0IG91dC1vZi1vcmRlciBQYWlyaW5n
IENvbmZpcm0gaW4gU0MgbW9kZQ0KDQpbWW91IGRvbid0IG9mdGVuIGdldCBlbWFpbCBmcm9tIG5l
dGRldi1ib3Qrc2luZm9Aa2VybmVsLm9yZy4gTGVhcm4gd2h5IHRoaXMgaXMgaW1wb3J0YW50IGF0
IGh0dHBzOi8vYWthLm1zL0xlYXJuQWJvdXRTZW5kZXJJZGVudGlmaWNhdGlvbiBdDQoNCkV4dGVy
bmFsIEVtYWlsOiBUaGlzIG1lc3NhZ2Ugb3JpZ2luYXRlZCBvdXRzaWRlIEFSRVMuIFBsZWFzZSB2
ZXJpZnkgbGlua3MsIGF0dGFjaG1lbnRzLCBhbmQgc2VuZGVyIGRldGFpbHMgYmVmb3JlIHRha2lu
ZyBhY3Rpb24uIFJlcG9ydCBzdXNwZWN0ZWQgZW1haWwgc3Bvb2Zpbmcgb3IgaW1wZXJzb25hdGlv
bi4NCg0KSGkhDQoNClRoaXMgaXMgYW4gYXV0b21hdGVkIG1lc3NhZ2UuIFRoaXMgc2VyaWVzIGxv
b2tzIGxpa2UgYSBmaXgsIGJ1dCBpdHMgY29tbWl0IG1lc3NhZ2VzIHNlZW0gdG8gYmUgbWlzc2lu
ZyBzb21lIGluZm9ybWF0aW9uOg0KDQogLSBIb3cgdGhlIGlzc3VlIHdhcyBkaXNjb3ZlcmVkLCBl
LmcuIGhpdCBpbiBwcm9kdWN0aW9uLCBoaXQgZHVyaW5nDQogICBkZXZlbG9wbWVudCwgc3l6Ym90
IHJlcG9ydCwgbWFudWFsIGNvZGUgaW5zcGVjdGlvbiwgTExNIG9yIHN0YXRpYw0KICAgYW5hbHlz
aXMgdG9vbCBzY2FuLg0KDQogLSBXaGV0aGVyIHRoZSBpc3N1ZSB3YXMgYWN0dWFsbHkgdHJpZ2dl
cmVkLCBvciBpcyBvbmx5IHRoZW9yZXRpY2FsDQogICAoZS5nLiBmb3VuZCBieSBMTE0gYW5kIG5v
dCBwcm92ZW4gYXQgcnVudGltZSkuIElmIGl0IHdhcyB0cmlnZ2VyZWQNCiAgIHBsZWFzZSBpbmNs
dWRlIHRoZSBzeW1wdG9tcywgbGlrZSB0aGUgc3RhY2sgdHJhY2Ugb3Iga2VybmVsIG1lc3NhZ2Vz
Lg0KDQpQbGVhc2UgZG8gbm90IHJlcG9zdCB0aGUgc2VyaWVzIGp1c3QgdG8gYWRkcmVzcyB0aGUg
YWJvdmUuIEluc3RlYWQsIHJlcGx5IHRvIHRoaXMgZW1haWwgd2l0aCB0aGUgbWlzc2luZyBpbmZv
cm1hdGlvbiwgc28gdGhhdCByZXZpZXdlcnMgY2FuIHRha2UgaXQgaW50byBhY2NvdW50Lg0KDQoq
SU1QT1JUQU5UKjogSWYgeW91IGRvIHJlcG9zdCAoZm9yIG90aGVyIHJlYXNvbnMpIC0gcGxlYXNl
IGluY2x1ZGUgdGhlIHJlbGV2YW50IGluZm8gaW4gdGhlIGNvdmVyIGxldHRlciBvciBjb21taXQg
bWVzc2FnZXMuDQotLQ0KVGhlIGV2YWx1YXRpb24gaXMgZG9uZSBieSBhbiBMTE0gc28gaXQgbWF5
IGJlIHdyb25nLCBpZiB5b3UgdGhpbmsgdGhhdCBpcyB0aGUgY2FzZSBwbGVhc2UgcmVwbHkgYW5k
IGV4cGxhaW4uDQo=
