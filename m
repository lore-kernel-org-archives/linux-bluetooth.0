Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716562;
	b=Ho7D+XaBjIwTfIGGKktNDqTKKGUwP9XlbmPeUw3Oi7uohHay9ds1X3/qh1mkZGArkheS
	 LB4+woOhqE62KhIt00otWlOlfR2XGBitu7TsEfwZ4peCfwzjk0rFkwuZYFolLz3Bt6H0D
	 /cJORaKxI3guy1gPvUfZx1C+eIe1FI0AVbCKS+3U4nLqVk/vwxyHnwQxXUwtpN/V0FXLg
	 B6xF9zihSj1nhpH0DwS2i4bXT0L7+xUVBuXhWz+maWXkGbCCXsUALt0v1ueELBmY/tNfV
	 abs2lZ/GeHHZed7BML830Jma7BnLn9+1TX9PCvbxmNYtpmDf895ra7nFOb9MDaCZ6Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716562;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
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
	bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
	b=1iyxIY9C17vtvryDbnqDotgAj7hgglSBLXaTerytA1jkRObpPPudyOVFZPbhDF3uNncY
	 qHNhdt1axiilsjtfD7zoMGwjz501YV2lobDpu4UpdRcJD1OxVqITUmjX5Pqyg3XXbrlhO
	 ugQ1k75bTaE1CDXkvss1P/Wf02dHURqSUdFlfTzd40HDoFsnqnYbxXhVR3FNFWyowfHaQ
	 bDDRxPJcdNaREA+/qXdZqTjfwUlRkn6/7tejj7k55turtfwUokonbZXYxaKjevZNNZiF+
	 DP15Ddf2c7hIvXmKQyDUgIwqsFdbaVvH6Y4CF++QMcjzpUGApLpNOOCC3Y4EOoiRHYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XVPgdtL3;
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="wNud/1Ls";
	arc=pass header.oldest-pass=0 smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C75C606A31D;
	Tue,  8 Dec 2026 07:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C75C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=XVPgdtL3;
	dkim=pass (1024-bit key, unprotected) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=wNud/1Ls
X-UUID: cc384980f2dc11f1a7aecdb2598be72c-20261208
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-ID:Content-Type:In-Reply-To:References:Message-ID:Date:Subject:CC:To:From; bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
	b=XVPgdtL3te+OIl6oyN6EONBOhmmhXvYH6VaHqRyF94xGpocGyd80bwloaOhWV0vXNG1Gj8H5DaznKhlXHkqZnYBQv/anio/dkhb6s2Z5/ajR9kN8RQ2SRViwa2BzPW1W9dF3wCQLwZbR4N1Ive11Jnoxed/lZ6ae4dAvJcT35og=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:b6cfd3ad-d677-4ceb-836c-adc32f502f90,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:9e1e9b1a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:80|81|82|83|102|110|111|836|865|888|898,TC:-5,
	Content:0|15|50|99,EDM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:n
	il,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: cc384980f2dc11f1a7aecdb2598be72c-20261208
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 16584276; Tue, 08 Dec 2026 15:55:55 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 8 Dec 2026 15:55:54 +0800
Received: from SI4PR04CU001.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 8 Dec 2026 15:55:54 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kKNYHx9UC/g+E2A0j1zJGIUVuBPBjz7qfJ4lYePdLhev370+C0r6G2Fdaykntc7TZKU1AnUF3+HpIu5m1NtAt37TWaLvOwpdsR2tn9aD+eaP8poGN3Q6NhfWrDa76HowRj3/RBTomlnyTgq+TloSpUbebO68KbcLjhttc+AyT44qt0U4zf6xcW0aGKRlHhS6C6UzizfLC+ng6C6yBaKDlvyWJ6v6fsH27JkTIvWbWlBdmtseFrVmqlyE5AOWXOv/evA163/ZdpxzFMgaYmN8E45ngFX1skFt4WBC90XguFlEt3ywCc2dLAPwc450mNIklPyDAKpfU0IOK4uYoSYacg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
 b=rmJvwvfTz8wJOeej8tn4KhAX0RkTJKjppXK1ruWwmAxWhGUNS81JSQd2CNfkixAus/f9WLXrxOYWJOtl1PGwJ+S+Hc+a5XqU4pIT6uVn+fw9ZUs64hRxP0osJ+IFie2yl1eWgcdsLFYeCDfSr1Va+mg4CT5SckRb0/8y1OuGbe0LalHj+Wy6rlK4BBRej5RKuoKd9uIhBGAeRUPPIH7XGmMXpTVGMAg2dhJbbt3byzWBS/o4Kb5RaSJ52MFDBhwQLINV+VV3c96ZKuPwAUCC8XdWhYoXqS0QFzQQf7vKdW5dtO+2yPKsJgEz3W6PndXTmeXKZAuh+YPbGWggkg8GAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV6FSDDbHwarJxaJqCKBzV8El3oGmynfQtoMarQ0YP0=;
 b=wNud/1LszgretCWIDxSaPaRZeCHp2o1F4svBlQ2unSfXZfTSa7ZNdCkZipaRCsXc0qrd7VI04NWrtrR+tqykr7zTw1gY3NOXyCmfQRCRYg8cXsARgr4AwysSDMtHJvftVr5K/kdRZx98PtHTdKqAJSCz7QlyRKHXo9l/nkgiOms=
Received: from SEZPR03MB8664.apcprd03.prod.outlook.com (2603:1096:101:225::8)
 by KUYPR03MB10022.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 07:55:51 +0000
Received: from SEZPR03MB8664.apcprd03.prod.outlook.com
 ([fe80::9849:d39:242e:712a]) by SEZPR03MB8664.apcprd03.prod.outlook.com
 ([fe80::9849:d39:242e:712a%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 07:55:51 +0000
From: =?utf-8?B?Q2hyaXMgTHUgKOmZuOeomuazkyk=?= <Chris.Lu@mediatek.com>
To: "luiz.dentz@gmail.com" <luiz.dentz@gmail.com>
CC: =?utf-8?B?SGFvIFFpbiAo56em5rWpKQ==?= <Hao.Qin@mediatek.com>,
	=?utf-8?B?V2lsbC1DWSBMZWUgKOadjuaUv+epjik=?= <Will-CY.Lee@mediatek.com>,
	"marcel@holtmann.org" <marcel@holtmann.org>,
	=?utf-8?B?U1MgV3UgKOW3q+aGsuasoyk=?= <ss.wu@mediatek.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"johan.hedberg@gmail.com" <johan.hedberg@gmail.com>, Sean Wang
	<Sean.Wang@mediatek.com>, "linux-bluetooth@vger.kernel.org"
	<linux-bluetooth@vger.kernel.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
Thread-Topic: [PATCH RESEND] Bluetooth: btusb: Add USB ID 0e8d:e028 for
 MediaTek MT7928
Thread-Index: AQHdhe80uGGuiDGt0EaSUsFY3C24r7dSGDiAgACrGIA=
Date: Tue, 8 Dec 2026 07:55:50 +0000
Message-ID: <0fd440923c73d24aeb0127b0eda19c404c750cdd.camel@mediatek.com>
References: <20261207020345.22917-1-chris.lu@mediatek.com>
	 <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
In-Reply-To: <CABBYNZJTZeFoud7mRU3As51XiGwSwdCafkVzENbxpZRR5hweTg@mail.gmail.com>
Accept-Language: zh-TW, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: SEZPR03MB8664:EE_|KUYPR03MB10022:EE_
x-ms-publictraffictype: Email
client-request-id: aec70b3a-4084-4939-9cb3-b2c8144086fa
request-id: 57f3f75a-4bf1-4189-4ad8-08df5500ad89
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|376014|366016|1800799024|11063799006|4143699003|22082099003|18002099003|261102123227099003|261028144727099003|56012099006|261021121427099003|261026140227099003|261022105027099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: 3Ximvp+bc8nVLlfVMRDTFQfNHry7mwjeCow59I3K/sTgFrBF7yiLNxPCDzZ+kLOMf4DLVTIqn1yrZ3qaUzONSANTSM4nQ+0Wocn08EeWzyrR4XWlnlr8ehm6FwLT0jWa3h76dCuirwUM3K8GNoq6ne1UkNOn85KblCqiFXzkfqCxicPh+g2SN4Dv9d8glZk4S5m/a9oA/2r7GRMMjD1WM/iitXoFZdogsp1cjJQyKNQwzmj39IS/dKHFm9eMZo6ddjQ8nPW85Jrr+sUPBJHmPLLuOKqapUywqAcQ91k9HdChIn7nNmmQayqNcBwDE+Lcb1GF9Jv23n+AAapIlb5EqSNXJ/XSoZH93RWuiKS1aL+aRlD9iwvmwKMmpePz0Y+aUw++sr/FiiWtmWWX6RxJ8nO0b139NcNO4/4JPddG1rAGYapWM+If5+Rd/QV8WeAG87Y/ijrJO1rr5AUW9GorRgCR3w4Y1KEtzCH0pnDf5NcwzGTxk30dx3SAm/Tqe5SbxEEbfIf3A+C2bDcDZ+6T/htls0VqHtT4WG2h7ZQQ3nWfFFeakqWfUmzkzDnauTqRTwBGeNOoXXikE4k07KsZRiJizU8RdqQ5Q7Qcfq1b1UnrxzcJxdpAlGxNylXy47fJ3QBSZflw3VeO3WLkM5VFlI+0ZY91Gg1WXhiaVZ7/Xm8=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(11063799006)(4143699003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(56012099006)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L1JtcFRWMEdPNjgzc1VuVnpJRlJGVVZKRXBqZ1UwRXdNSU00M1FYVGlLaHdP?=
 =?utf-8?B?WmNmSGhQQzU4Q1pmR1BuQ00yYnloSUJKMDlUYnBiL2tqYnVvUi9qMmpDRHZk?=
 =?utf-8?B?NWo1VW1ubko4S3JDbk5ZQTlHdkZ5KzB5eGU3bU02a2pOL08vUTBGVzhjcC90?=
 =?utf-8?B?alFXV2h3dFNMc0VrTHlpUHQrOGhGUUJZcUVRV3kyZWFXajE0SDQwM2UycnEx?=
 =?utf-8?B?aWJiMXRrQmU3MnhIT1QxSDFIdmVBVnIwV1VJbWJVMG12dWJFTXRiYXdUSjNZ?=
 =?utf-8?B?YlVuejR0U2ZUWDVZU3BzcXB5UWZCWlhSMEI1azh1S0F4SXlRR1AvQjViaGFI?=
 =?utf-8?B?ckxhMTBidnh1MmV5Unk0TzBIbVlVQXhyTzR6NG5nUDhSUlNoQU8zd0JXNVhO?=
 =?utf-8?B?L3h6cUV1REtZc3c4QlV0Y3N5aVN1cDBxYlNKZ0JqbjV6bE9qNVhUWEtDaXcv?=
 =?utf-8?B?amx4NjZ4UklxMWRZOGlvWnJGTjJMd3R5NCtxd2tYY01IM1lRdW9nMDdjWENn?=
 =?utf-8?B?M0wyVDVIT003dnQ1aGtHVTd4a1A1K2VLNVVOazgyY2NmVHNXbzRORlpCUWsy?=
 =?utf-8?B?UGRES1MxTW9rbnlabWpPejYwejRkdHFncENtbGZ4b0hUVGtLeENWbGsrOXdt?=
 =?utf-8?B?Z2FiTExrUXY5VlFHaG93WWhUeU1UTkpwNmhMZ1V6NWk4aEtja0lobElqaWNS?=
 =?utf-8?B?bkgvbStPcXM3azBQeENDNHV1angxMjFsL0krZlUxSTk4LzdKUHFBMUFNZ25D?=
 =?utf-8?B?RnFMbmNDenVwRXkwdEgwdUNwN0hhQVRHMzlzQnhwUzVIbktJdVNHd01tV1JJ?=
 =?utf-8?B?dzA2Yk0vQXpvTldGMEJQL043RVJOUEVLYTRqcmhpWWRReWlvaTZPaHNhd1FD?=
 =?utf-8?B?dTJRNU1GdEpHZ2NKaU5VOVdYeE5LcldCUjJyZXBrVldONElzUDE1K0hJWmJI?=
 =?utf-8?B?K2w2RUtrR2dlNU80VnluSy8wN1Brd1d2MWhxOEgvWGd0Q3hxYStqblppQ0tq?=
 =?utf-8?B?NWduTFhBTk5WMnZHcFVWRTZhdDF6ZSs3NXVZS1grT0JITm5DaisxWHNvcjdP?=
 =?utf-8?B?Mk9nOWxwQkhzYVdXS1VDaWJyMk5IanNyMEpsVUR2NllGWmh4ZXFkUVUyZ2Nr?=
 =?utf-8?B?a2g5SzVFMnlZRVFWNjc4Vkw4cUozZDhtQnNrdUpRNUZnRWFteHcyVGdXNUNy?=
 =?utf-8?B?cUJjTW5vZDJORHgvZ1ROd2huR25ETEIxZ3pWdS9NclpPWlVaZHE4QlpidkE4?=
 =?utf-8?B?alVtQk55QTBlYVRhTDRFNkFlM0o4Y3pVNHZEWXhuem5uYlVrenBJbXhWVjJS?=
 =?utf-8?B?TnpjUS9tZWExbVFNdkl4U1VqaHlSSGNkM1ZweGR2cXhTNS9OTnRpOU9yQm8v?=
 =?utf-8?B?RzkvYVlKMkp5aGZ0VW9jUjRQbFcremE3a3hsUC85WTFoUmJSRVFTbGpQTVZy?=
 =?utf-8?B?QXBFVUlZTGhyb2dYY3ZkVHVTa21HOGdPbFJBcHVrakc0cWZSYkY5dk1PMUxp?=
 =?utf-8?B?YnA1d3RsREthR3VBZTJndnlUVlNoVWEwZ0ZrNHR0bnMxQkxDTmlSR05sZUFX?=
 =?utf-8?B?S1Uya3UxNlZxMkl4T2l0d1E3ZUUrVEpzRUgvT1JCSk5uWXd4QytFdUdUemhK?=
 =?utf-8?B?U3poQXRjR3ZRVVRiWm1yUU4xSmRTUDNkZ0dWSjZWbytJYitmTHZnaVhqU0Yx?=
 =?utf-8?B?eFAzc1UyNWF5Kzl0d1RTd1ZJWmdic1JsZ281YUpGdlRVcWxzUm9nYVVxbHRG?=
 =?utf-8?B?ZWQvOWgycUpoczNsaUllTVB2Y1k1SmVmY2xyQklLams2WURQYXh1QkJQbjJ6?=
 =?utf-8?B?cnlSREhLeEdTMVdTc0NsWmxBTE9JUUJxRERSMWRlNFJNNlZWN3EwdHZvTzNT?=
 =?utf-8?B?SDN4c1N1M1hVZE5wSmJ0WmtpWjY4anJscWFNbHFneEJFRHFJZERqRlJUUzYw?=
 =?utf-8?B?aEMwRS95TjBnMW45NWZVZ2UrKzMwZ2dZNVVpdnMzVXFtQnh5SjlwSGdOTWM1?=
 =?utf-8?B?cWpLQ0F4S1JPY2MydWZhRDk2cjhCdzZFcmpHcHV3NWJob2NKS01XWWt6NlFt?=
 =?utf-8?B?aTNIVVlvV25GZDFvSG03UWNBd0xuL3dPQVlGSWdIa21uRm90U2pMb3V6Rjlr?=
 =?utf-8?B?N2NiVHp5cHhKQ0tKOFMrQmtaeVl0MlA3QnRPcExZTk5HZHovaVZxOWJXcWZS?=
 =?utf-8?B?cVB2cFJha1VxUWpqeVp6S1dZaVMzNURDWUZ1WElqeFk0Y0ZiQWlWNlFxS005?=
 =?utf-8?B?QXlJcE02NWZlMzZXTWIvUWF3UTNPMGVrMldKNFVVSmZNVjhXb0pzSGR5djBs?=
 =?utf-8?B?ZWxobllFWkxxQ05OZmhBMUVBQlByK1VsUEVZNFAzbjFvOXpVeVBxUT09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <EF09E2180C06D54DA310A422544BB56F@apcprd03.prod.outlook.com>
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
X-Exchange-RoutingPolicyChecked: WupQqXTXFzePD3Zxs2kFZze0l5a82sOm88ESpR6Q65qtWL/z7SeuAq7zefULFARR36Vfk7+EOr3pdwYlSEmwpL0X+q+kcx1XjaiEcxzwS06bCFsxNlh3evfX94BOhTNaVOQeL9UETJT4bZaWxWidMXEqZtqORQTR0vB27eqIN6cLX4fLt4hjZ5clgouwjSaEozCOlkBYNKRlk9oo/gR4U9BIwoQhEZZO0NEdDQk4qK6uF9CQjh+0gwgYXXteciwZedr9URMhHvyug4mbIwnFra0SrpQCoYb53tUQBMt0huhGnjFyy4J9D/fE1nuIcSFB/24BOe3fMzSs8n+zDLQH3A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SEZPR03MB8664.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57f3f75a-4bf1-4189-4ad8-08df5500ad89
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 07:55:50.8661
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ae8VZoDiUb2eUUTWg2P6Xb+TTPdQRNvqizfSfo0Hg/4Yfnn5AyatmfufQ3g49Pm6bZ44KrBGL5jnoioXK9LCRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KUYPR03MB10022

SGkgTHVpeiwNCg0KT24gTW9uLCAyMDI2LTEyLTA3IGF0IDE2OjI5IC0wNTAwLCBMdWl6IEF1Z3Vz
dG8gdm9uIERlbnR6IHdyb3RlOg0KPiBIaSBDaHJpcywNCj4gDQo+IE9uIFN1biwgRGVjIDYsIDIw
MjYgYXQgOTowM+KAr1BNIENocmlzIEx1IDxjaHJpcy5sdUBtZWRpYXRlay5jb20+DQo+IHdyb3Rl
Og0KPiA+IA0KPiA+IEFkZCB0aGUgVVNCIGRldmljZSBJRCBvZiB0aGUgTWVkaWFUZWsgTVQ3OTI4
IEJsdWV0b290aCBjb250cm9sbGVyLg0KPiA+IE1UNzkyOCBpcyB0aGUgbWFya2V0aW5nIG5hbWUg
b2YgdGhlIGNoaXAsIHdoaWNoIGlkZW50aWZpZXMgaXRzZWxmDQo+ID4gYXMNCj4gPiBNVDc5MzUg
KGNoaXAgSUQgMHg3OTM1KSBpbiBoYXJkd2FyZS4NCj4gPiANCj4gPiBUaGUgaGFyZHdhcmUgSUQg
b2YgdGhlIEJsdWV0b290aCBpbnRlcmZhY2UgaXM6DQo+ID4gDQo+ID4gVVNCXFZJRF8wRThEJlBJ
RF9FMDI4Jk1JXzAwDQo+IA0KPiBXZSBub3JtYWxseSByZXF1aXJlIHRoZSBjb250ZW50cyBvZiAv
c3lzL2tlcm5lbC9kZWJ1Zy91c2IvZGV2aWNlcyB0bw0KPiBhdHRlc3QgdGhhdCB0aGUgaGFyZHdh
cmUgZXhpc3RzLg0KDQpTb3JyeSBmb3Igb3Zlcmxvb2tpbmcgdGhpcy4gUGxlYXNlIGlnbm9yZSB0
aGlzIHBhdGNoIGZvciBub3cuDQpJJ2xsIHJlc3VibWl0IGl0IG9uY2UgZ2V0dGluZyB0aGUgdXNi
IGRldmljZSBpbmZvcm1hdGlvbi4NCg0KPiANCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBDaHJp
cyBMdSA8Y2hyaXMubHVAbWVkaWF0ZWsuY29tPg0KPiA+IC0tLQ0KPiA+IMKgZHJpdmVycy9ibHVl
dG9vdGgvYnR1c2JfbWFpbi5jIHwgNCArKysrDQo+ID4gwqAxIGZpbGUgY2hhbmdlZCwgNCBpbnNl
cnRpb25zKCspDQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvYmx1ZXRvb3RoL2J0dXNi
X21haW4uYw0KPiA+IGIvZHJpdmVycy9ibHVldG9vdGgvYnR1c2JfbWFpbi5jDQo+ID4gaW5kZXgg
N2Q1MTBjMzk5ZWMzLi4zNDlhNDFiOGE0OGYgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ibHVl
dG9vdGgvYnR1c2JfbWFpbi5jDQo+ID4gKysrIGIvZHJpdmVycy9ibHVldG9vdGgvYnR1c2JfbWFp
bi5jDQo+ID4gQEAgLTg1MCw2ICs4NTAsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCB1c2JfZGV2
aWNlX2lkDQo+ID4gcXVpcmtzX3RhYmxlW10gPSB7DQo+ID4gwqDCoMKgwqDCoMKgwqAgeyBVU0Jf
REVWSUNFKDB4MmM3YywgMHg3MDA5KSwgLmRyaXZlcl9pbmZvID0gQlRVU0JfTUVESUFURUsNCj4g
PiB8DQo+ID4gwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAN
Cj4gPiBCVFVTQl9XSURFQkFORF9TUEVFQ0ggfSwNCj4gPiANCj4gPiArwqDCoMKgwqDCoMKgIC8q
IE1lZGlhVGVrIE1UNzkyOCAoTVQ3OTM1KSBCbHVldG9vdGggZGV2aWNlcyAqLw0KPiA+ICvCoMKg
wqDCoMKgwqAgeyBVU0JfREVWSUNFKDB4MGU4ZCwgMHhlMDI4KSwgLmRyaXZlcl9pbmZvID0gQlRV
U0JfTUVESUFURUsNCj4gPiB8DQo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoA0KPiA+IEJUVVNCX1dJREVCQU5EX1NQRUVDSCB9LA0KPiA+ICsNCj4gPiDC
oMKgwqDCoMKgwqDCoCAvKiBBZGRpdGlvbmFsIFJlYWx0ZWsgODcyM0FFIEJsdWV0b290aCBkZXZp
Y2VzICovDQo+ID4gwqDCoMKgwqDCoMKgwqAgeyBVU0JfREVWSUNFKDB4MDkzMCwgMHgwMjFkKSwg
LmRyaXZlcl9pbmZvID0gQlRVU0JfUkVBTFRFSw0KPiA+IH0sDQo+ID4gwqDCoMKgwqDCoMKgwqAg
eyBVU0JfREVWSUNFKDB4MTNkMywgMHgzMzk0KSwgLmRyaXZlcl9pbmZvID0gQlRVU0JfUkVBTFRF
Sw0KPiA+IH0sDQo+ID4gLS0NCj4gPiAyLjQ1LjINCj4gPiANCj4gDQo+IA0KDQpUaGFua3MsDQpD
aHJpcyBMdQ0K
