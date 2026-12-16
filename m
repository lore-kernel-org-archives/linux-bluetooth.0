Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797433147;
	b=PfB96p49Yyu7AFlUOGCsSNxy0UJMqmQddrY180oZelRqlkrsLBdCQct1y/NY6iT/Fyzp
	 /hj8YrcVqNfZ+sUDFW2XcAy3x4Qd+wwBJuHy4luypdTA9UMVgtARwXM3ICsUT6JN0HLZh
	 YNj6TKyHT7liGjSXJj7i2YwI3vViqHgvbdQPXS72FAHgW5gccYnvbs/bl+bOQR8GZLsmv
	 ig7oBg9n+rjbM4QxPJQ/eocEQA5EAEXc6iT6Joo0HM2Gysv7airbxEQ048MDEEdd/AVca
	 jItev/SAkqgeSmuN4hScQETf3+1lRW2db5YouFlQDGPwN2expxI0uXkY0fWu+8YNDpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433147;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 msip_labels:x-ms-exchange-messagesentrepresentingtype:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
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
	bh=Ktq8np6CDyUhfomtXQVwQKxAvzC5FfWpMA0lYTNj4e4=;
	b=TvDMux3jhB60fypk1twldvpjuEWbd2LbdyEjqeoFerlZNQh4UU4QiXm/oSpL/EzgWpj9
	 QcPIYNIEThg80O930oPYcOVJs7HqtBUzcutwNoW/1Ehle1ISA+BJ72e64Nl1+/8mZ1gzB
	 d4/knOm61KkgnMp6O8LtxpZZqZyuBIOdwGh09ffV0AwjqWGYlTJB/iGW9W3ClgRxCFnb0
	 ciz+vVzu6bWlXYjsoUiNR3m1UmYIJlai54MNViN3pFTQsCuj9+qLDVhQ4bjPgFuWPfdYy
	 BmJmtefuPRmDakLnCZXAAdXKffOs9vtpGQ0ZjKt1q5CPuZ/YNBp/MpGZa1m6ywbJl7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=live.com;
	spf=pass smtp.mailfrom=live.com;
	dkim=pass header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=W1g4JYRP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.34
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazolkn19011034.outbound.protection.outlook.com [52.103.43.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7B6606A32E
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 14:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B7B6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=live.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=live.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=live.com header.i=@live.com header.a=rsa-sha256 header.s=selector1 header.b=W1g4JYRP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PsRPqzpy0FkdOcY9YPHA3RhMikV3fpZhVSvnlL86ORH8MXLlmFuqf0m65Ee7jOJ88pirTeazyR/Yt0l6Izbk2OAx29bdIEtPpZgAYcDHSM1PdIuCCEjK+hmEDlDnJe7QwDRWCrqFytpF4bAY2JJKZ58d2aZxl0+uM4zjrwtGf9sVIihy/Kj6Ll/Ei8i3oTje11CidVMbalFeDajJ5t9iLcBaKirIguiwpLa2HfjDFjnTwEbFBCkBTYiRRuEx2KPzgx2QfbZUY4qCRAB3BALMLPEWkNTMBEPnm0aGNzopaRByxma7eVyXGIOf71OaHUrYKbr+WAs50mdDmFnC55UHBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ktq8np6CDyUhfomtXQVwQKxAvzC5FfWpMA0lYTNj4e4=;
 b=im87TR6H7ccTKTqADT+mcMAwIl3xpkbwteo5MUIA4sAqOjno9bF1oIRaAMSW/NE0340ayvmdDlvaKyQnmKgfir6mrijfjGGvBhXEciCG/bdUL7d76BVjzeCX0q+niOCYviZtwkbgWd5tldZTUCZrXV2XUuwwHb2dsIyao7Ei7t01GqTK9/AKC52sawtiOO69xhezD9IQxjADMeNcWjV+SdvyYBPkcZ2FdkF11mQhUIHe0NjFn89mpg9awLHNJtZOrqlNEU6EEVgAqs+UTKpfkt4/ZZL4sJFaNGPy9zIxEYBtJeLjoqX7JImJsvgML3+/uQxkQjZqySigrXI8vlCb8w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=live.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ktq8np6CDyUhfomtXQVwQKxAvzC5FfWpMA0lYTNj4e4=;
 b=W1g4JYRPm1mQWT10iZQj/hY7krW7Ndu+sa76t3/Jn35kkNx9ZzJONXcjWN8LtJ1whfm9OTTp+fdFow3JUzNzZWIYhm0OtI4DW5a0g8HawZNLAzSGET6ZnG8S/WVIiXikwZsLqER0LtkoG/YYGVrNHsR73FGdYn/LEFRMTKEF9GsgVpbZd79FMG28t9v1Qogzbng1uw0MsTaDGvDXVKZkL1H2RGj+qoOU/Q7hklFPPHxayGQCGSZznbmuqKOvnHuvQqYi4o8x8IGWWhtUMqWMpvYNp6wN3CTkQau2h31M66+viU75o7DeUzcQsYwIv8m2Yd/oa4UmrBhQbpvbty00kQ==
Received: from TYCPR01MB12021.jpnprd01.prod.outlook.com (2603:1096:400:37c::9)
 by TYCPR01MB9354.jpnprd01.prod.outlook.com (2603:1096:400:196::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 14:59:03 +0000
Received: from TYCPR01MB12021.jpnprd01.prod.outlook.com
 ([fe80::ff8e:fc5b:2e24:df2a]) by TYCPR01MB12021.jpnprd01.prod.outlook.com
 ([fe80::ff8e:fc5b:2e24:df2a%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:59:03 +0000
From: liao ken <lparam@live.com>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
CC: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject:
 =?utf-8?B?5Zue5aSNOiBbUkVHUkVTU0lPTl0gQmx1ZXRvb3RoOiBMMkNBUDogTVRVc2ln?=
 =?utf-8?Q?_(48-byte)_check_breaks_Huawei_FreeBuds_3?=
Thread-Topic: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
Thread-Index: AQHdisTVtKl5GyBjEk+C0VxE2NlrXbdeI0sAgAGjB+c=
Date: Wed, 16 Dec 2026 14:59:03 +0000
Message-ID:
 <TYCPR01MB120215FE27348986EDF7D8E4CA05E2@TYCPR01MB12021.jpnprd01.prod.outlook.com>
References:
 <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
 <CABBYNZKbzqm7T8foUdT6ZM5ct0edff6Kd-S+Cq3+ExugiP_wEg@mail.gmail.com>
In-Reply-To:
 <CABBYNZKbzqm7T8foUdT6ZM5ct0edff6Kd-S+Cq3+ExugiP_wEg@mail.gmail.com>
Accept-Language: zh-CN, en-US
Content-Language: zh-CN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: TYCPR01MB12021:EE_|TYCPR01MB9354:EE_
x-ms-office365-filtering-correlation-id: 9c17db59-ff7c-47b3-0983-08df5b851fd3
x-microsoft-antispam:
 BCL:0;ARA:14566002|12121999013|51005399006|15030799006|15080799012|24021099003|8062599012|8060799015|19110799012|5040399003|31061999003|3412199025|440099028|102099032|3430499035|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?bDJUL1FibjZvZ2lDUzl2ZndTWGx5MVJ4MmZtazZhT0ZuaTg5SVNYL0dteHZm?=
 =?utf-8?B?WTB5UVZEYmhkbVV0aCsvRDUxSnJnR0NRVzg3UU02ZWJRNFVHcU4xU3UxWnVH?=
 =?utf-8?B?aWp0YlV4U0ZHSk5XcEdkWFlMNGw1djVYd25SZ0dFZG5SWW13eGtGNC9RK25n?=
 =?utf-8?B?K0pFLytXaVB1Sm9jS1Avd2lTWlI4Z2UzTW5aWUIra3d2RS9ja1RhUWhWTzd0?=
 =?utf-8?B?bFYreWNvY1NMdGtoUEVqSTBKcnI4YkY3VFh3ZkpxN1NjbXRKUDBJc2JGeXQ0?=
 =?utf-8?B?aVg2aU5TYTgra3R4am95S2lqWHVnTEJja0duKy80U0pYR0JCZDg4Skt3TEdr?=
 =?utf-8?B?OGFhNE43Uk92Qk12YkVGU2cwOFJMb3NsQjAzNzR1RE5UbWRFbUtxSE9lTHhj?=
 =?utf-8?B?d1hjZlJuQjN0QnBpNmxCaytPakxzM1VjOGpOaHEzUG9MQU1LNWUvTTBReERG?=
 =?utf-8?B?RmV3aWlYZnh4TVZWdzFJZXZ1Ykl2WmR2bDBsOVo4WVg2bmt3eVBsTG05OXJT?=
 =?utf-8?B?QXVYdHBkekwyS1VnQ2lhdWs0MW9sRDYvK2ZzVmQzUEtWY2pIU3RVTGJzVTdU?=
 =?utf-8?B?eWpvRzdnRkNzTGt2KzlELzEyUU4zZ3pWWEJhS3RadzZtWFBWZkNCRFY3eERF?=
 =?utf-8?B?b2k5dVJLYWFLVnYvdE00eFFMa0xyR21VdTdMbXRJUkNtS2Z4QXBibFp3dWNu?=
 =?utf-8?B?alZiU09wd2Y1UmhRWDV6cW5MTE5qYktsM0thVmJKd1Fpb056WjR4a0R2QThS?=
 =?utf-8?B?RjEvVW5iSDFsUUs5NWxPWW40SWk0cXhLdzZsc202cGg5VFZMN0Q2NWhoYjJl?=
 =?utf-8?B?bGlBTFM0c0p2Y3NBcEtMaUxlQlBGcXBvUEpHeWhqYW9wZWRTZUx1aFhrV3BN?=
 =?utf-8?B?N3lBelpleHhpWVdxOEdwb2NFc0J0R0FRZkdEWHExeFpQaWpES01hRE90ZDE3?=
 =?utf-8?B?OEZCL1lLbmFSSUxkMXdWK2hjVC9jMDdOK0p2elBBbVp6bDNKcFY4L0J0cUxT?=
 =?utf-8?B?eGovRUtoekwybisvRVpuUEx1YTU3WFJmbzl3Z1F1bXNDbVZndFhaNk03cGN6?=
 =?utf-8?B?NkVCS2xiTmJXcWtXaFFrREhKS0NtbWVTQmFWOTlzMGlVK3BUQ1hqbzBtSTdI?=
 =?utf-8?B?L3YzSDlFSnhjNVFhS2xMQ1Q2bTE3cnNXSGphS3ZXdE5Cc1JscVRXdVdRbWpx?=
 =?utf-8?B?b25tRlRBTys3VG0yRGh2ekZucG51dXc2a2tQb3JLNHpXbS9DZkpXYU5HS20y?=
 =?utf-8?B?YUZ2ZEU0ekM3TEVWZGErMDdYd3MvR3RHdnUxMWpIcWh1VVhiaHEzK0NKeTVG?=
 =?utf-8?Q?+w+VN/K60fux8o0skesjlv6U0+XRaxb4Rv?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?UnlScVJrQnpMM2daUU8wQ3ZKR3VGUGhQd25TMU9zZXpzYjQ5QWpzaDR6citr?=
 =?utf-8?B?SUZvNlNIR2VVZXpTT01wSms1TmVoaHYzQ1ErOUFTS1RjanBVWjFYalpyaHR0?=
 =?utf-8?B?NUYxcGcrVlBTdXI4N1hTblB0VC9IZTNlS3JyZllRcURqZ2dwNkg4VDRObVdW?=
 =?utf-8?B?L0szeCtSaHBveHN6dFU3T1o4cmNRVFZBcXJRemdLbEVqY2h2NVpmVzRvSnF4?=
 =?utf-8?B?b0EwcEVPR2xHWFQzb2tvcEhPNzFXRmhud01TNjhhRnNnS3oyaXRBNUN4Vnkv?=
 =?utf-8?B?RDlsaGtUcSt5b1U1SzcxZFhtRi9pYzhNNi9vRjlxUXRQL3VJbmQ3V1kzZE5I?=
 =?utf-8?B?em9qQTZLSzEyVFRVemNZRHhBeCs0MGtDRk82TVlSbzVXakYwMjg1S25XZkFa?=
 =?utf-8?B?MEVzdHh2QlEvTmtKWTFXTksvZGRMVy85dWc5TjFrcGJRY0xzMURCYlVKZVhi?=
 =?utf-8?B?Z2ZpenhGaGd4a0hFS0VJditMLzRPdU84b3VXTWhXSFJSTUJBRGVIN0VRNGJ0?=
 =?utf-8?B?REhQOC9rbEI1T0R5M0tPKytPYStadi9abWJBQm15OUFtS3dqY1pqQ2xrSnM1?=
 =?utf-8?B?VndQaXlobjNVR1M3UXd2eTQ2ZnpYbGFzTXdoOVdITGJXeGJ1NlBRcXU3UVdi?=
 =?utf-8?B?QjB5U2lZcWRiOEdsNDZhbkNvQlFSaVRna2J6aWx3MTJEY1JXcHI2UnRrTkxW?=
 =?utf-8?B?ODVGWmpzMzVIdHN4NEVaSk02WFVHUWM0L3BuSDBJSGt1dUwzdnNPaWVEN1R6?=
 =?utf-8?B?bDJUdkM4QU9lWk1ldEM3eERYNFAyaEhDM3ZLbGNjaHdpcGRLWGQrcjJFNGt6?=
 =?utf-8?B?dEIwOExoRTVwaHJ2WnFGb0NnYXlGSWhxQVJkSjlhMTJPL2MzMzRtWk1GTXpn?=
 =?utf-8?B?UGtucXJkMktQNW9zaG9WcThsVXZ4R0FRL2Z4WjZGZGpYVjh0ck5SUzJDcmNV?=
 =?utf-8?B?bXhpckhvUUlac3FtckUwbnJCM0h1U3NXRjVkZXBacjNpQkFiTVpNb2RLaHJ1?=
 =?utf-8?B?SnpIeG1rTXQ2ekphV2hSNHhCR0lsbFJIUkMyTlVMck93ZmhOUUVDOUpJWU5D?=
 =?utf-8?B?U1h1dWU5OXZTM2d4bUtQdUsvR0hsOEJqQUxETWxwbll6NzVoc0dRZ1F5UURU?=
 =?utf-8?B?SlpaT2cwbzN1SUh0TXYwZnB4djh3ZS93VmowZ29kQW1va3N1bXRxUENYWDc1?=
 =?utf-8?B?WkR5bGsrcElFNmlBV2R1ay95b3pYR1BjMFFuM3Q3bE5aMzVKK1RnMHRiUFZw?=
 =?utf-8?B?czkydk1RMG5CbkJuemxURTh5b1BCT0JzK2tab2xxbEFoTFQ4dzQwdWcrUEJq?=
 =?utf-8?B?UHNaMmQzdjIrRzlhN3JuanV5VldsSW5KQzd5dmpkTW5ueDI5QU8zeTdDQS9w?=
 =?utf-8?B?NVROcWF4N3ZsOHd6dThTWThMOUdNa1RlSzlpTU8xK0tGRXFvYlV3Znl4K3hS?=
 =?utf-8?B?bW92QTJXMGFNSHd2QlE0RkMzR3VQcCtTZGlCQk5LdEZVb1FvaFM4eEUraHg1?=
 =?utf-8?B?ZWJrK2UrM2tVeno1OWZadHI1eG5CelA2Q1NUdjdnUlN2TVJzakdWMFRoS1ll?=
 =?utf-8?B?VGxpQm44aXVKQktMYXg2RzlhaHhnWENISVlGVFJOT0Y2UHpxcWVzRnJjMy9n?=
 =?utf-8?B?RE9Oay9JejVpV1Z1aUdrc0JwZkozNGdhNE5aSlZwaE1Gb2d6MFNxNXRKK1BU?=
 =?utf-8?B?TExQMmNGNm1QUk9UU1ZpQ2VOQnBzcFRqUERhaTZkUjdqL2VHQjd0OWVrbTM5?=
 =?utf-8?B?TjN3dnRkVEJURllQWEc3V3h2ckdRVG5EbkhkVnd6RjdrVkVleGM5RXdMekw5?=
 =?utf-8?B?Nm1ZNXlvQUZBSmkvTGFKdXk0ZE1iL3U4TDdLWFl4eFFmaGRqODZjaGhKamty?=
 =?utf-8?Q?8o83hp46Vwxnb?=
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
X-OriginatorOrg: sct-15-20-9412-3-msonline-outlook-b83fc.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TYCPR01MB12021.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c17db59-ff7c-47b3-0983-08df5b851fd3
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 14:59:03.2514
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB9354

SGksDQoNClRoYW5rcyBmb3IgdGhlIHJlcGx5LiBUbyBjbGFyaWZ5LCB0aGUgSENJX0NPTk5fRU5D
UllQVCBjaGVjayB3YXMgb25seSBhDQpxdWljayBsb2NhbCB3b3JrYXJvdW5kIHRvIGNvbmZpcm0g
dGhlIHJlZ3Jlc3Npb24gb24gbXkgaGFyZHdhcmUgd2l0aG91dA0KcmVvcGVuaW5nIHVuYXV0aGVu
dGljYXRlZCBhY2Nlc3MgLS0gSSB3YXNuJ3Qgc3VnZ2VzdGluZyB0aGF0IGVuY3J5cHRlZA0KdnMu
IHVuZW5jcnlwdGVkIGxpbmtzIHNob3VsZCBoYXZlIGRpZmZlcmVudCBNVFVzaWcgbGltaXRzIHVw
c3RyZWFtLg0KDQpJZiB0aGUgbWFpbiBjb25jZXJuIGlzIGxhdGVuY3kgYnVpbGR1cCAvIGFtcGxp
ZmljYXRpb24gZnJvbSBwYWNraW5nIG1hbnkNCmNvbW1hbmRzIGludG8gYSBzaW5nbGUgQlIvRURS
IHNpZ25hbGluZyBwYWNrZXQsIGl0IG1heSBiZSB3b3J0aCBub3RpbmcNCnRoYXQgd2hhdCBIdWF3
ZWkgRnJlZUJ1ZHMgMyBzZW5kcyBpcyBhICpzaW5nbGUqIGNvbW1hbmQgKG9uZSBMMkNBUCBFY2hv
DQpSZXF1ZXN0IHdpdGggYSA2NC1ieXRlIHBheWxvYWQsIDY4IGJ5dGVzIHRvdGFsKSwgbm90IG11
bHRpcGxlIG5lc3RlZA0KY29tbWFuZHMuDQoNClNpbmNlIDQ4IG9jdGV0cyBpcyB0aGUgbWluaW11
bSBNVFVzaWcgaW4gdGhlIHNwZWMgcmF0aGVyIHRoYW4gYSBzdHJpY3QNCm1heGltdW0sIHdvdWxk
IGl0IG1ha2UgbW9yZSBzZW5zZSB0byBib3VuZCB0aGUgbnVtYmVyIG9mIGNvbW1hbmRzDQpwcm9j
ZXNzZWQgcGVyIHNpZ25hbGluZyBwYWNrZXQgaW4gdGhlIGwyY2FwX3NpZ19jaGFubmVsKCkgbG9v
cCAoYW5kL29yDQpyYWlzZSBMMkNBUF9TSUdfTVRVIGFib3ZlIDQ4LCBlLmcuLCB0byAxMjggb3Ig
NjcyKT8gVGhhdCB3b3VsZCBkaXJlY3RseQ0KcHJldmVudCBtdWx0aS1jb21tYW5kIGFtcGxpZmlj
YXRpb24gb24gYm90aCBlbmNyeXB0ZWQgYW5kIHVuZW5jcnlwdGVkDQpsaW5rcyB3aXRob3V0IGJy
ZWFraW5nIGRldmljZXMgdGhhdCBzZW5kIGEgc2luZ2xlID40OC1ieXRlIEVjaG8gUmVxdWVzdC4N
Cg0KSSdtIGhhcHB5IHRvIHRlc3QgYW55IHBhdGNoIHlvdSBwcmVmZXIgb24gdGhlIEZyZWVCdWRz
IDMgaGVyZS4NCg0KVGhhbmtzIQ0KDQpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fDQrlj5Hku7bkuro6IEx1aXogQXVndXN0byB2b24gRGVudHogPGx1aXouZGVudHpAZ21h
aWwuY29tPg0K5Y+R6YCB5pe26Ze0OiAyMDI25bm0MTLmnIgxNeaXpSAyMTo1OA0K5pS25Lu25Lq6
OiBsaWFvIGtlbg0K5oqE6YCBOiBsaW51eC1ibHVldG9vdGhAdmdlci5rZXJuZWwub3JnOyByZWdy
ZXNzaW9uc0BsaXN0cy5saW51eC5kZXYNCuS4u+mimDogUmU6IFtSRUdSRVNTSU9OXSBCbHVldG9v
dGg6IEwyQ0FQOiBNVFVzaWcgKDQ4LWJ5dGUpIGNoZWNrIGJyZWFrcyBIdWF3ZWkgRnJlZUJ1ZHMg
Mw0KDQpIaSwNCg0KT24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6NDnigK9BTSBsaWFvIGtlbiA8
bHBhcmFtQGxpdmUuY29tPiB3cm90ZToNCj4NCj4gSGksDQo+DQo+IEFmdGVyIHVwZ3JhZGluZyB0
byBhIGtlcm5lbCBjb250YWluaW5nIHRoZSBjb21taXQ6DQo+DQo+ICAgQmx1ZXRvb3RoOiBMMkNB
UDogcmVqZWN0IEJSL0VEUiBzaWduYWxpbmcgcGFja2V0cyBvdmVyIE1UVXNpZw0KPg0KPiBteSBI
dWF3ZWkgRnJlZUJ1ZHMgMyBoZWFkcGhvbmVzIGNhbiBubyBsb25nZXIgc3RheSBjb25uZWN0ZWQg
YW5kIGF1ZGlvDQo+IHBsYXliYWNrIGlzIGNvbXBsZXRlbHkgYnJva2VuIChlbmRsZXNzIGNvbm5l
Y3QvZGlzY29ubmVjdCBsb29wKS4NCj4NCj4gRW52aXJvbm1lbnQ6DQo+IC0gT1M6IFVidW50dSAy
NC4wNC41IExUUywgQmx1ZVogNS43MiwgUGlwZVdpcmUgMS4wLjUNCj4gLSBBZGFwdGVyOiBJbnRl
bCBBWDIwMSBCbHVldG9vdGggKDgwODc6MDAyNiwgaWJ0LTEwNDAtNDE1MC5zZmkgdjYwLTQ4LjIz
KQ0KPiAtIExhc3Qga25vd24gZ29vZCBrZXJuZWw6IFVidW50dSA2LjguMC0xNDItZ2VuZXJpYyAo
YWxzbyA2LjguMC0xNDQtZ2VuZXJpYykNCj4gLSBCcm9rZW4ga2VybmVsczogVWJ1bnR1IDYuOC4w
LTE0Ni1nZW5lcmljLCBVYnVudHUgSFdFIDcuMC4wLTQ0LWdlbmVyaWMgKDcuMC4xNCkNCj4NCj4g
U3ltcHRvbXMgJiBIQ0kvTDJDQVAgdHJhY2U6DQo+IFJpZ2h0IGFmdGVyIEFDTCBhdXRoZW50aWNh
dGlvbiBhbmQgZW5jcnlwdGlvbiBzdWNjZWVkIChFbmNyeXB0aW9uIENoYW5nZSBbdjFdKSwNCj4g
dGhlIEh1YXdlaSBGcmVlQnVkcyAzIHNlbmRzIGFuIEwyQ0FQIEVjaG8gUmVxdWVzdCBvbiBDSUQg
MHgwMDAxIHdpdGggTDJDQVANCj4gbGVuZ3RoIDY4IGJ5dGVzIChjb21tYW5kIHBheWxvYWQgNjQg
Ynl0ZXMpOg0KPg0KPiAgIDEuIEZyZWVCdWRzIDMgLT4gSG9zdDoNCj4gICAgICBMMkNBUCBTaWdu
YWxpbmcgQ2hhbm5lbCAoMHgwMDAxKSwgTGVuZ3RoOiA2OA0KPiAgICAgIEVjaG8gUmVxdWVzdCAo
MHgwOCksIElkZW50aWZpZXI6IDB4ODEsIENvbW1hbmQgTGVuZ3RoOiA2NA0KPg0KPiAgIDIuIEhv
c3QgLT4gRnJlZUJ1ZHMgMzoNCj4gICAgICBMMkNBUCBTaWduYWxpbmcgQ2hhbm5lbCAoMHgwMDAx
KSwgTGVuZ3RoOiA4DQo+ICAgICAgQ29tbWFuZCBSZWplY3QgKDB4MDEpLCBJZGVudGlmaWVyOiAw
eDgxDQo+ICAgICAgUmVhc29uOiBTaWduYWxpbmcgTVRVIGV4Y2VlZGVkICgweDAwMDEpLCBNYXhp
bXVtIFNpZ25hbGxpbmcgTVRVOiA0OA0KPg0KPiAgIDMuIH4yMzAgbXMgbGF0ZXI6DQo+ICAgICAg
SENJIERpc2Nvbm5lY3QgQ29tcGxldGUgKDB4MDUpDQo+ICAgICAgUmVhc29uOiBSZW1vdGUgVXNl
ciBUZXJtaW5hdGVkIENvbm5lY3Rpb24gKDB4MTMpDQoNCkRldmljZSBzZWVtcyB1bmFibGUgdG8g
cHJvY2VzcyB0aGF0IHRoZSBNVFUgaXMgNDggZXZlbiB0aG91Z2ggd2UNCmluZm9ybSBpdCB3aGVu
IHJlamVjdGluZy4gVGhpcyBtaWdodCBiZSBiZWNhdXNlIGl0IGRvZXNuJ3QgdW5kZXJzdGFuZA0K
UmVhc29uIDB4MDEgb3Igc29tZXRoaW5nLiBXZSBjb3VsZCByYWlzZSB0aGUgTVRVIHRvIG1hdGNo
IDY4IG9jdGV0cywNCmJ1dCBvdGhlciBkZXZpY2VzIG1pZ2h0IHJlcXVpcmUgZXZlbiBoaWdoZXIg
TVRVcy4NCg0KPiBJbiBibHVldG9vdGhkIGxvZ3MsIEEyRFAvQVZDVFAvSEZQIGFsbCBmYWlsIHdp
dGg6DQo+ICAgcHJvZmlsZXMvYXVkaW8vYTJkcC5jOmNvbm5lY3RfY2IoKSBIVVAgb3IgRVJSIG9u
IHNvY2tldDogQ29ubmVjdGlvbiByZXNldCBieSBwZWVyICgxMDQpDQo+ICAgcHJvZmlsZXMvYXVk
aW8vYXZjdHAuYzphdmN0cF9jb25uZWN0X2NiKCkgSFVQIG9yIEVSUiBvbiBzb2NrZXQ6IENvbm5l
Y3Rpb24gcmVzZXQgYnkgcGVlciAoMTA0KQ0KPg0KPiBWZXJpZmljYXRpb246DQo+IEkgcmVidWls
dCBibHVldG9vdGgua28gZm9yIDcuMC4wLTQ0LWdlbmVyaWMgd2l0aCB0aGUgZm9sbG93aW5nIG9u
ZS1saW5lDQo+IHdvcmthcm91bmQgaW4gbmV0L2JsdWV0b290aC9sMmNhcF9jb3JlLmMgKGwyY2Fw
X3NpZ19jaGFubmVsKToNCj4NCj4gLSAgICAgICBpZiAoc2tiLT5sZW4gPiBMMkNBUF9TSUdfTVRV
KSB7DQo+ICsgICAgICAgaWYgKHNrYi0+bGVuID4gTDJDQVBfU0lHX01UVSAmJg0KPiArICAgICAg
ICAgICAhdGVzdF9iaXQoSENJX0NPTk5fRU5DUllQVCwgJmhjb24tPmZsYWdzKSkgew0KDQpPaywg
c28gdGhlIHJlYXNvbmluZyBmb3IgdGhpcyBjaGFuZ2UgaXMgdGhhdCBpZiB0aGUgZGV2aWNlIGlz
IHBhaXJlZCwNCndlIGNhbiB0cnVzdCBpdCB3b24ndCBuZXN0IGNvbW1hbmRzPyBBZmFpaywgdGhl
IG9yaWdpbmFsIHByb2JsZW0gdGhhdA0KdGhlIGNvbW1pdCAiQmx1ZXRvb3RoOiBMMkNBUDogcmVq
ZWN0IEJSL0VEUiBzaWduYWxpbmcgcGFja2V0cyBvdmVyDQpNVFVzaWciIHRyaWVkIHRvIGZpeCB3
YXMgdGhlIGxhdGVuY3kgYnVpbGR1cCBmcm9tIHByb2Nlc3NpbmcgbXVsdGlwbGUNCmNvbW1hbmRz
IGluIGEgc2luZ2xlIGNvbW1hbmQsIHdoaWNoIGlzIGFsbG93ZWQgaW4gQlIvRURSLiBUaGVyZWZv
cmUsIGENCmJpZ2dlciBNVFUgYWxsb3dzIG1vcmUgY29tbWFuZHMgdG8gYmUgbmVzdGVkLiBJcyB0
aGlzIHN1Z2dlc3RpbmcNCmRpZmZlcmVudCBNVFVzIGZvciBlbmNyeXB0ZWQgdmVyc3VzIHVuZW5j
cnlwdGVkIGxpbmtzPw0KDQo+IFdpdGggdGhpcyBjaGFuZ2UsIEZyZWVCdWRzIDMgY29ubmVjdHMg
aW1tZWRpYXRlbHkgYW5kIEEyRFAgYXVkaW8gd29ya3MNCj4gc3RhYmx5IGFnYWluLCB3aGlsZSB1
bmVuY3J5cHRlZC91bmF1dGhlbnRpY2F0ZWQgb3ZlcnNpemVkIHNpZ25hbGluZw0KPiBwYWNrZXRz
IGFyZSBzdGlsbCByZWplY3RlZC4NCj4NCj4gV291bGQgaXQgbWFrZSBzZW5zZSB1cHN0cmVhbSB0
byBlaXRoZXIgcmVzdHJpY3QgdGhlIDQ4LWJ5dGUgTVRVc2lnIGNoZWNrDQo+IHRvIHVuZW5jcnlw
dGVkIGxpbmtzLCBvciByYWlzZSB0aGUgYWNjZXB0ZWQgQlIvRURSIHNpZ25hbGluZyBNVFUgYWJv
dmUNCj4gdGhlIDQ4LWJ5dGUgbWluaW11bSBzbyBleGlzdGluZyBkZXZpY2VzIGxpa2UgSHVhd2Vp
IEZyZWVCdWRzIDMgZG8gbm90DQo+IHJlZ3Jlc3M/DQo+DQo+ICNyZWd6Ym90IGludHJvZHVjZWQ6
IEJsdWV0b290aDogTDJDQVA6IHJlamVjdCBCUi9FRFIgc2lnbmFsaW5nIHBhY2tldHMgb3ZlciBN
VFVzaWcNCj4NCj4gVGhhbmtzIQ0KDQoNCg0KLS0NCkx1aXogQXVndXN0byB2b24gRGVudHoNCg==
