Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.7
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797140977;
	b=rNXVdJL110/YV4ofZXb8NFGRpQMAbDdTwPNMPQsPBpuv2mDbRMebD4Kb1Cx0WwOlVDAE
	 wyMBJfx1dxCY8/jM9hb74KHUNujG8HWfuxBz1bQar7BD2VTKHRd6ANZ5mn7cZokgJroL0
	 ek4G2/D9UmI+1bSfMDEkgxdwffeXdrzEVGpNvUWqK+aNCMQqpHodhyWwCGgkDAP40uQ+l
	 3/cfOoq7TYImDvAoFZIUvTtukYin+CcQfTH5gTYTvV6ZgBxAqYXep7fa2aUWMTTaRAhpE
	 3++g+OVNaiCC8RPkEKyxjEwa/41Z+vhxGcQlHb5ekLHzfbAijVbjT9EwtsQa4yHVvqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140977;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-exchange-messagesentrepresentingtype:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=yxjywsCFwlVUQUhOVRAE6thHs4EzLIDOX+Pv/qD11Go=;
	b=BTdLcvRIgXXcsANEgVCVG2cNMZJ8fJPaxwvYRYDmsZ5wka9ZLNT3OThScvhmt1sQ3m06
	 G8LLkMq9HeXvIxiNivnzbP03yj8AJ4kYkiPrOvcsohdjgKHINbPVjTCYKvC7a1VuIWYQY
	 SV4LSjl4yw9MGi8bRWx190ZaRQ0zdNXQMOZJQHbSFbvoPEpfOA5qLFRM7rhNbOmmgb04K
	 HgAXd2Kw8SOZC/ES968Rx+XCh7fFi8WXOLZS78AL+nZNPlOOn/iqXzPNbsie5DLskN/Mm
	 SabBEihaXerv3w04G77CBlSjC18I0JJY8wT+9OFCjWoZYw52U+c9AcgDZIOeS6z4GQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=hM4pBN2K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.7
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazolkn19010007.outbound.protection.outlook.com [52.103.43.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F63606A31D
	for <linux-bluetooth@vger.kernel.org>; Sun, 13 Dec 2026 05:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=hM4pBN2K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N4cMoMjZk4wdDui54teOteo0WeDJg+8IJinwq4IRxfyzhRugzf8HSEsnG/IVBoi7Exq5wIGUJxzmDwJeG/eP8xqfkQv8I1d7Sp2ZI0GKksIa4RS0U/JnT5GTzkADtcWddJmPFNSJEcbNZWwqMle+W/i0XzpIUILz0aq0bskyFNtQWWrrZQ9jdQg9RQMzzDpe+ivf3sGp7vWRoVCIKGrWPHahefYegLn6hp9Ccbb8vFb5tgmH4oqRzE2wu8LWWtRL3ZcYAkOraFJdQtHsKR96eq3/9+idsvDMU42YWy4v50/xUpO6doIDlig17Fa5SF7mnwD0mF4xMpwFekhXL9wsdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yxjywsCFwlVUQUhOVRAE6thHs4EzLIDOX+Pv/qD11Go=;
 b=LGWIHwIz3GrrdMQqfoeHruunpbX5wauKKeoAwsdUYBasapzDBSoVWGZ8JqEuOZ2jSNm0YNFrAymTjt9q0sMlYfFwuwMnxUsoZdneIp/yqZ3R4o/DMiVjPlCMUsSOnPQu9B0YQxVbezVfJSqglcAVRME7UotYOIE0EgH5a+yQw7LzhoDyV5URHXcBW725/AKA4BJ32AwEOxZJ5nDpaFQ+ApJQInouGqOxMnCCcBOCrTX+9rK/M6SDyMLkctuNmkrG9UwO4YHB8X3bC2kmFRLuBtXrqgdXPI80vZyo2DG6i5kb6c0f4yFMcsrH4aKBsC8Wz6F6qhsJVaTesi/XZkZa+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yxjywsCFwlVUQUhOVRAE6thHs4EzLIDOX+Pv/qD11Go=;
 b=hM4pBN2KmLiPIjovjP3LiyZOKyBURdWd7B5Xr3M0lfNY+pyeLXVvxzdilfTHXMxTuW2KGA7dpWpmUSLjB39DwCWBdhCR8/u1U/yNIRoLt2Hx/uMuGffcdw3FEEv+UXSOHFE/6cQ6MRIUwn98W/0ENbotyaflPt5OYZth873XWf5XQs0Ii0Dn2uPUpDnY/yD5ET9t7P1l4j3oeDK3qhvFMsmEe7Pa0p1X1Q4wYHv6ZOaj+XqPeVVAz5xcWL85J8G2x4jIbl+hnoZxMIg6QWW8jLa8nEfQwf7ANJmM2KSu4yt+CpM8TRaRPcOrKUMRbodns5GnJIVr+vPhkQ1Z68mJGA==
Received: from OSRPR01MB12031.jpnprd01.prod.outlook.com (2603:1096:604:235::5)
 by TY3PR01MB11472.jpnprd01.prod.outlook.com (2603:1096:400:40a::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 05:49:33 +0000
Received: from OSRPR01MB12031.jpnprd01.prod.outlook.com
 ([fe80::a7b2:6cf8:4d50:bca9]) by OSRPR01MB12031.jpnprd01.prod.outlook.com
 ([fe80::a7b2:6cf8:4d50:bca9%2]) with mapi id 15.21.0709.009; Sun, 13 Dec 2026
 05:49:33 +0000
From: liao ken <lparam@live.com>
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
CC: "regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"luiz.dentz@gmail.com" <luiz.dentz@gmail.com>
Subject: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks Huawei
 FreeBuds 3
Thread-Topic: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
Thread-Index: AQHdisTVtKl5GyBjEk+C0VxE2NlrXQ==
Date: Sun, 13 Dec 2026 05:49:33 +0000
Message-ID:
 <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: OSRPR01MB12031:EE_|TY3PR01MB11472:EE_
x-ms-office365-filtering-correlation-id: c14add33-b32c-41c0-6165-08df58dcdcff
x-microsoft-antispam:
 BCL:0;ARA:14566002|4040399003|4140399003|39105399006|31061999003|8060799015|19110799012|24021099003|8062599012|20031999006|12121999013|7071999006|15080799012|15030799006|40105399003|3430499035|102099032|440099028|3412199025;
x-microsoft-antispam-message-info:
 =?gb2312?B?bFFFOFluakxYc0ZnVkZqMGRTMVltc3lYUUpYeUFONUV6dUJ1UVZzNG9KUzIy?=
 =?gb2312?B?MThLdzRGdGFHRURlT1RvMzBhM0FhcHdOeTBVODhBMmJZM3pEMjR0Q3Z6TDgy?=
 =?gb2312?B?bWZiQjgyNnVGZVZUdkRLY0hVS1JLYWFVM0o5bXFmdzhxR1dLbTNhaHN3NGRq?=
 =?gb2312?B?MktxWEYxaHNQRnJCbHpYaHA1S3U0MlgwUDdQZ0RsMnNZdEZSdmNab1hxd2hJ?=
 =?gb2312?B?ZEI3eDQ1dXkzeEg4LzJmTkY4MXdQcFE3UVFaRmNQYjBmNk5YUGlETW1tME1m?=
 =?gb2312?B?alBKK2JRZlFGeGwwejZocEpCanlYVnR4Q1VFcldSMWRUb0lCSmNLMXBjYXQ4?=
 =?gb2312?B?eGphbkN6VTdlZ203U3pNeUpUbWVpT202SkFTL2hNeVQ4SzhRc1BYY2Fiaitn?=
 =?gb2312?B?SUZWYy9ueUpsb3owVjMyeTMrMXB4ZnNBQVI4cnJhak9YaUcvNUs4ZHIraXQv?=
 =?gb2312?B?S05pOHNHTGk2cTRrdTRja01iMjZTOWJ5L09LUlRxUnRtTWt2RFArSVpxUmRm?=
 =?gb2312?B?aWM5Yk01Y1RnVDNzUE9mTStVOE1hZTZHaE1TQVVuN2V5cndPWHJ2Sld2SGFp?=
 =?gb2312?B?RHBvY3M2b2UrZ0N6RWdPajJQMXBOelZJdlBpREY0MDVTWlp5TDJYckZwWW9B?=
 =?gb2312?B?QUF4anNJUWRXbWd3a0t2aWVtWmpWbW00dzU5bXF3RDNVeVZWSmtIM1p5NUVi?=
 =?gb2312?B?Nk9wMktKTS9EV0JIWXJYWjFXaGxobVoxcUFsMUNYczBOUFFFd2hVYlFHQVVr?=
 =?gb2312?B?U1JzRjQ3SWljWStnS3JRU1NnUkNLaEhadVd0KzVjdFhrY1JJNG5oQjVITHBT?=
 =?gb2312?B?aXFRWFVCMVlqWEYrY05rajV0TkNvejJlOFlETnRybXRLZ0xjMFRDNElMQzds?=
 =?gb2312?B?Nm9zR212U0NoaTluazZZQUUwQkluYUZDbkZZRy81WmFwUTVBQjRGdHJUTG13?=
 =?gb2312?B?aFRVZ3VPVjMzMnFZYjFzcGZIdUZ5UU1SWHhCVDVIUW9XM3lxZDFOT1hLSUV3?=
 =?gb2312?B?Yi9xQ3RFYnVOSkhIVWpqU2IxdG4wQzl3SFlGQURNZzNCQUdNcHJkWFY4bC9E?=
 =?gb2312?B?SnRNZ0xKNDZuM016ejhNelNHZU0za2RIUUFJdFhnRElYdjV3TW82Vzk0T0ts?=
 =?gb2312?B?OUhQSWNwTDZNOVFkbUNsZFZhZmhkWS9COEV1S1NXcTB4VjNBTnhpZUpVbkx3?=
 =?gb2312?B?MkMrQXl5Sm94OXNMaHF5dHJsL0FWa0dSMll1cHR6TWlmekxhOThYcDQxOEFa?=
 =?gb2312?B?TjFjYXl3cU9sbzRCVFpKZkpJUzZJUkRpd2tlVXFaRVZ0eTIwazBTclh4bFI1?=
 =?gb2312?B?TUZyZDlsYTltUkNHMFRhUnAzRkxNWEoyeVNWWUFsVlNRTExqVVUvZlQrNjRq?=
 =?gb2312?B?ckIvK2tnUFpuZHh6WHNCRDRTYnUzZCt4Zk1oUSs0UTNLL05qWndvdzcvK1Q1?=
 =?gb2312?Q?q1cDqBEl?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?gb2312?B?UkF0R1ptN3h1eTh0TE00MG1pR0tabnN0QlJ1aC8xRlpveXlXM0ZGcHBsVUE1?=
 =?gb2312?B?eFJHNXpQRjgyc2Q0L0xyTkFZQjA2MWVHbmxpdnN4V2ZVSDM2d3NGby9KNU1M?=
 =?gb2312?B?dy9OKzJKckF3NStDWnlxRnZzQWFvZFd6OVgzRUZxRTlWMlNucHFDMjh4N3FZ?=
 =?gb2312?B?ZXNUVmtBZjJpemN4ZDhLYkhQS2RnbFgwZzRUVjBMWlRTd2dQcmR4a3lBaisw?=
 =?gb2312?B?blZyeFlqa2QwRzkxTUhHaEVHbU9IUWMvMUlGRnJYREVEdTNvbE1wSFo5WURy?=
 =?gb2312?B?dzBXS0d5NGZabHowVXZKWml6MUxKRlBzOHB3YnFIc0p0Ykt3WXppVkoyQWdW?=
 =?gb2312?B?TmNMdVdqUk5LdEdWY1U4dHdOUm1nRjY1ZEhtUUFiTVFrRWFnSHAva0hrdW9x?=
 =?gb2312?B?b05qQlNiNE9nOXUrZlVoOEpES2I5UW0yQ2ZGNTl3OHJGeGw5UUtpaVVRMmp2?=
 =?gb2312?B?VEF5RWxzMjJobjVTYjZQM3d2RlRYSVB1eWV0dmsxelRHdi9GS245QnhRZHZ4?=
 =?gb2312?B?MVpIM1pPc3IxdmdHU0pUVGIrSmZHZlVUM0trZFRZcER6LzdBcXdzSzRSLzgv?=
 =?gb2312?B?UEZpclVFd2RieENZRUd6MVU0S3ZUT0RQZS9vQ1lKb2JWKzIrTFBzZEU3NmZI?=
 =?gb2312?B?RUw5UFJUaW9sWFdpNTV3YmFDL0ZVQzhuRmJrZ3pNTVVIajhtek5UbmNOcEVX?=
 =?gb2312?B?RXg4eVNSaTBpQ0ZQZjdoYXA3d3VhUmFsRzhkck9sRmI5ZHhFTndjODhlNmhk?=
 =?gb2312?B?UU5aN1UxaGpFMlZzeTNvQlc1YS93bkJjY3VlVnJZYzNvcXEyWkd4WEgvZ1JE?=
 =?gb2312?B?a3FmS2o0NDZCZVdNVS9DVkpCMFU1bW9kaHg1Y1hMVUVNNmk1bkVkVnJuc0pS?=
 =?gb2312?B?Q2JZOU5uWW8zZnlvd0kvOFI4VXd2RUMyK2ZsQ0p1dzd1KzVVRDNTdXF2Tlpz?=
 =?gb2312?B?cHAvV1prVS9JLzk5dkpmR0VNd2t6aHUrU3BBT3JCN1dBZGx5dnVxYjRkbU15?=
 =?gb2312?B?V3krMWVmZU5Ya1oxNUZ2NURoZ09oRWhGbHQ3bFQwdEwvOXNaWWM1RGdXM2Rq?=
 =?gb2312?B?Q2pPbDdjV01sNEdxMG9wdW5ZakZLTkVnNG5xYVZpL3NDVmo3MnhoUEExZFow?=
 =?gb2312?B?Sm8rWUZYMU9Ka0Y2YmdwNzA4MW9WZEMvaHV3UjFyVTczdEZlbVE5dWZJd3h1?=
 =?gb2312?B?dzVMK0ZzaWQ0L1BsZmFkZlQwUVRBUlFHWVJhQVFPVU9Ha0lMdnpuSzhzS0Fs?=
 =?gb2312?B?bTVEU0QwN2o0SVVUcElPY3Zvams1UGdCQVp6M21UeGJSNkdvUW1SNUxKK1Jj?=
 =?gb2312?B?RWdFRUNydzlnak5Qbk1XZVAvNDR6SFRpY0tmbk0zeWdZdmZrOVNuZkxNKzZH?=
 =?gb2312?B?N3NIeHVqVnArSWpqMWF4QXRJcW42VHo0bVNUdklIVXNEenZEdHVVODNQYlA5?=
 =?gb2312?B?SlphTUh4dUt1MDVvNVc4Nlp4QStJWlJWYlBZUm44Q0o5ejgwQ0pROEtud0ln?=
 =?gb2312?B?RU9qdEx5amdhRGx0aldhMFZiWVVmWDdPQzFyekYzTkEzRHJmTEE2ZGtBelha?=
 =?gb2312?B?cGdvMFlkUXo5RDVMS3RtOHNHWlJKRXI2YmVTQnRsZnJiOW9TTk92Zi9veDNY?=
 =?gb2312?B?dnVzYmlxb1NON2hkNG5NS3FhMllUWFpHa25JUjdLRENyU0trOHJmdFl1NnNV?=
 =?gb2312?B?MmJIV1MyUVVvTHVTaFN4ZUN4cHZ2Nktydjd3V3ZmZzZjdWZCU0o2ZEovWGVG?=
 =?gb2312?B?UEsrNU1oTGdEY1hhYlRXMVZ3bkZzTC96aUZveEx4YTIyaXJuc3l5UmtnVCtm?=
 =?gb2312?B?TlJHajJOSDA1MVRSenZUSTBzN2tkbWpIMjJaa1dKcVV3RjlxcUQvWlFYWXNs?=
 =?gb2312?Q?HeuET3v24PNh6?=
Content-Type: text/plain; charset="gb2312"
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: OSRPR01MB12031.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: c14add33-b32c-41c0-6165-08df58dcdcff
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 05:49:33.3570
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY3PR01MB11472

SGksCgpBZnRlciB1cGdyYWRpbmcgdG8gYSBrZXJuZWwgY29udGFpbmluZyB0aGUgY29tbWl0OgoK
ICBCbHVldG9vdGg6IEwyQ0FQOiByZWplY3QgQlIvRURSIHNpZ25hbGluZyBwYWNrZXRzIG92ZXIg
TVRVc2lnCgpteSBIdWF3ZWkgRnJlZUJ1ZHMgMyBoZWFkcGhvbmVzIGNhbiBubyBsb25nZXIgc3Rh
eSBjb25uZWN0ZWQgYW5kIGF1ZGlvCnBsYXliYWNrIGlzIGNvbXBsZXRlbHkgYnJva2VuIChlbmRs
ZXNzIGNvbm5lY3QvZGlzY29ubmVjdCBsb29wKS4KCkVudmlyb25tZW50OgotIE9TOiBVYnVudHUg
MjQuMDQuNSBMVFMsIEJsdWVaIDUuNzIsIFBpcGVXaXJlIDEuMC41Ci0gQWRhcHRlcjogSW50ZWwg
QVgyMDEgQmx1ZXRvb3RoICg4MDg3OjAwMjYsIGlidC0xMDQwLTQxNTAuc2ZpIHY2MC00OC4yMykK
LSBMYXN0IGtub3duIGdvb2Qga2VybmVsOiBVYnVudHUgNi44LjAtMTQyLWdlbmVyaWMgKGFsc28g
Ni44LjAtMTQ0LWdlbmVyaWMpCi0gQnJva2VuIGtlcm5lbHM6IFVidW50dSA2LjguMC0xNDYtZ2Vu
ZXJpYywgVWJ1bnR1IEhXRSA3LjAuMC00NC1nZW5lcmljICg3LjAuMTQpCgpTeW1wdG9tcyAmIEhD
SS9MMkNBUCB0cmFjZToKUmlnaHQgYWZ0ZXIgQUNMIGF1dGhlbnRpY2F0aW9uIGFuZCBlbmNyeXB0
aW9uIHN1Y2NlZWQgKEVuY3J5cHRpb24gQ2hhbmdlIFt2MV0pLAp0aGUgSHVhd2VpIEZyZWVCdWRz
IDMgc2VuZHMgYW4gTDJDQVAgRWNobyBSZXF1ZXN0IG9uIENJRCAweDAwMDEgd2l0aCBMMkNBUAps
ZW5ndGggNjggYnl0ZXMgKGNvbW1hbmQgcGF5bG9hZCA2NCBieXRlcyk6CgogIDEuIEZyZWVCdWRz
IDMgLT4gSG9zdDoKICAgICBMMkNBUCBTaWduYWxpbmcgQ2hhbm5lbCAoMHgwMDAxKSwgTGVuZ3Ro
OiA2OAogICAgIEVjaG8gUmVxdWVzdCAoMHgwOCksIElkZW50aWZpZXI6IDB4ODEsIENvbW1hbmQg
TGVuZ3RoOiA2NAoKICAyLiBIb3N0IC0+IEZyZWVCdWRzIDM6CiAgICAgTDJDQVAgU2lnbmFsaW5n
IENoYW5uZWwgKDB4MDAwMSksIExlbmd0aDogOAogICAgIENvbW1hbmQgUmVqZWN0ICgweDAxKSwg
SWRlbnRpZmllcjogMHg4MQogICAgIFJlYXNvbjogU2lnbmFsaW5nIE1UVSBleGNlZWRlZCAoMHgw
MDAxKSwgTWF4aW11bSBTaWduYWxsaW5nIE1UVTogNDgKCiAgMy4gfjIzMCBtcyBsYXRlcjoKICAg
ICBIQ0kgRGlzY29ubmVjdCBDb21wbGV0ZSAoMHgwNSkKICAgICBSZWFzb246IFJlbW90ZSBVc2Vy
IFRlcm1pbmF0ZWQgQ29ubmVjdGlvbiAoMHgxMykKCkluIGJsdWV0b290aGQgbG9ncywgQTJEUC9B
VkNUUC9IRlAgYWxsIGZhaWwgd2l0aDoKICBwcm9maWxlcy9hdWRpby9hMmRwLmM6Y29ubmVjdF9j
YigpIEhVUCBvciBFUlIgb24gc29ja2V0OiBDb25uZWN0aW9uIHJlc2V0IGJ5IHBlZXIgKDEwNCkK
ICBwcm9maWxlcy9hdWRpby9hdmN0cC5jOmF2Y3RwX2Nvbm5lY3RfY2IoKSBIVVAgb3IgRVJSIG9u
IHNvY2tldDogQ29ubmVjdGlvbiByZXNldCBieSBwZWVyICgxMDQpCgpWZXJpZmljYXRpb246Ckkg
cmVidWlsdCBibHVldG9vdGgua28gZm9yIDcuMC4wLTQ0LWdlbmVyaWMgd2l0aCB0aGUgZm9sbG93
aW5nIG9uZS1saW5lCndvcmthcm91bmQgaW4gbmV0L2JsdWV0b290aC9sMmNhcF9jb3JlLmMgKGwy
Y2FwX3NpZ19jaGFubmVsKToKCi0JaWYgKHNrYi0+bGVuID4gTDJDQVBfU0lHX01UVSkgeworCWlm
IChza2ItPmxlbiA+IEwyQ0FQX1NJR19NVFUgJiYKKwkgICAgIXRlc3RfYml0KEhDSV9DT05OX0VO
Q1JZUFQsICZoY29uLT5mbGFncykpIHsKCldpdGggdGhpcyBjaGFuZ2UsIEZyZWVCdWRzIDMgY29u
bmVjdHMgaW1tZWRpYXRlbHkgYW5kIEEyRFAgYXVkaW8gd29ya3MKc3RhYmx5IGFnYWluLCB3aGls
ZSB1bmVuY3J5cHRlZC91bmF1dGhlbnRpY2F0ZWQgb3ZlcnNpemVkIHNpZ25hbGluZwpwYWNrZXRz
IGFyZSBzdGlsbCByZWplY3RlZC4KCldvdWxkIGl0IG1ha2Ugc2Vuc2UgdXBzdHJlYW0gdG8gZWl0
aGVyIHJlc3RyaWN0IHRoZSA0OC1ieXRlIE1UVXNpZyBjaGVjawp0byB1bmVuY3J5cHRlZCBsaW5r
cywgb3IgcmFpc2UgdGhlIGFjY2VwdGVkIEJSL0VEUiBzaWduYWxpbmcgTVRVIGFib3ZlCnRoZSA0
OC1ieXRlIG1pbmltdW0gc28gZXhpc3RpbmcgZGV2aWNlcyBsaWtlIEh1YXdlaSBGcmVlQnVkcyAz
IGRvIG5vdApyZWdyZXNzPwoKI3JlZ3pib3QgaW50cm9kdWNlZDogQmx1ZXRvb3RoOiBMMkNBUDog
cmVqZWN0IEJSL0VEUiBzaWduYWxpbmcgcGFja2V0cyBvdmVyIE1UVXNpZwoKVGhhbmtzIQ==
