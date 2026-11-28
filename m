Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795900000;
	b=SRAps6KnYbUKa9qQIHQtLh1EXVP0+4hBJy8g7lHZzWoi+T76W6e7eBWvCc4F0T6JHj+3
	 cXoTcMPSBsvofTKNuXiiG1RVxy2B+2xFhFCX+GvPOYn/qy9XUiEGU8z/F+amHetH8DqtF
	 g5vZa1QCIPmrUt9X+jAwQkIBq4pDYuC7UMFHSwmqoqudCnIzhnCRpdS3PsoPVTTIew1bs
	 GmkHgM5/SelV3LgLtBKw6z6KGTzSZrW6VUHuv62Bf/h/ilIgVWZgiCBp/I1mnJ7mqXMcj
	 B4xbrqCwi0JyC1h1FJ0tNzPVctYWc/tU+3ZhiGwCo3Ht/h+oV6SOitS0+ONahg1Y+mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795900000;
	h=DMARC-Filter:Received:Received:Message-ID:Date:User-Agent:From:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CoCHDH6JcXn4h2YP0zt51VNKYuRDk2BN8MvLVfD6AGI=;
	b=XtV/XVzhCrQVd2yfcRwdEITHiY257LxAPoa3OvD8s0gnQl9LPKyOhLDskgEObI7+I8QQ
	 7SFxrRzbgsB9IbzDw2cakcRF+7KEoCPDO6C/xVKs3a79oSHl5YJQXCTT3zCRCC5iOlSVy
	 jcIVQoT8WJURobS4a7tgHyYUJUEwLe+DuZPSoFeGE9/P4wN234jjr5EMKJ9gkhJtoQxUN
	 RLfknGvjJBfewakS7b2jCXZfEOUt+5JpkzljasI20Ce2uBc01OZqaa04cN6OmfTHSqB/N
	 uz0D8DvBC9Hf8Y9K3ke/auKbPRb29I7X0Yv3Scj6O5a6GBSZBsjCt3apW3IqtL8KoSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=jwillmer.de;
	spf=pass smtp.mailfrom=jwillmer.de;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.35.80
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazolkn19013080.outbound.protection.outlook.com [52.103.35.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985AC606A31C
	for <linux-bluetooth@vger.kernel.org>; Sat, 28 Nov 2026 21:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985AC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jwillmer.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jwillmer.de
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sTPO3hWskG2QHDIXfKk1dr9JMssh9jKkEudm0xRJU5OcA9hDo8qBHrezQ/fHPdDOnpDHjv6lzIDquQR5QycnSCrG5uGtExVgICsFyBkHcv85y3iZplqggkbak4SUJHB5kcO+iK4Gk3SZwPtksBVcO7yzwn0dh/1PwBMI7Q32JPer0E/AgfZAwF6mQcnPBFCKQEsNKp+IEGbu3tYoK7U1GN5TonNFuiYrblkCcy/qchmi7saxdagbb55Ybt7koXH0P1AtT88iR4oQmLgD/UB1137QSfxNLi0frbcwYs99f5EA2uoEBPo+J4RAtBzRGTJ6cYXt7gbpCKiL0Xb5ejF81g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CoCHDH6JcXn4h2YP0zt51VNKYuRDk2BN8MvLVfD6AGI=;
 b=tJsZLgcsB5g8AbymiWFabmO1XH8U6mIBQDN1XYpQTSurB2sBtDMSaDh/efkw2xfHBJ+YlQpjJuIRWMIH5fYMeLGNaTErxE4NjrJ3iPeuJdJev8tDfYwqaHeYL4mYvjkWyTXp9iqHaE1wmxmpv+m/PJUVGDuVu1DkFpj9lv2u11dBGVdcFMUKeT2tqs5y6T2F75aUgTI2GqUkqZXq7np9sHpcIipI8sx0FQYtNfRzhCKQQCHSR83sGrn8uLdw/O+AQ6pKA0x2SuWMHMTLCi9TamUmzNDX1hlCjL8Z6UqtKaOuqzUdadAXBFqIy6xf4BBwqIFuGeMZCeVx4Vmsd+a9Aw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
Received: from VE1PR08MB5247.eurprd08.prod.outlook.com (2603:10a6:803:10d::16)
 by GVXPR08MB11129.eurprd08.prod.outlook.com (2603:10a6:150:1fc::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Sat, 28 Nov
 2026 21:06:36 +0000
Received: from VE1PR08MB5247.eurprd08.prod.outlook.com
 ([fe80::c16c:8c20:cce6:13fc]) by VE1PR08MB5247.eurprd08.prod.outlook.com
 ([fe80::c16c:8c20:cce6:13fc%4]) with mapi id 15.21.0662.004; Sat, 28 Nov 2026
 21:06:36 +0000
Message-ID:
 <VE1PR08MB52475775F37EC976EEFF679CD5402@VE1PR08MB5247.eurprd08.prod.outlook.com>
Date: Sat, 28 Nov 2026 22:06:34 +0100
User-Agent: Betterbird (Linux)
From: Jens Willmer <info@jwillmer.de>
Subject: Re: Bluetooth: btusb: Wait for setup to finish before system sleep
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>
References: <VE1PR08MB5247BE2C05F27B1A2675FA25D5712@VE1PR08MB5247.eurprd08.prod.outlook.com>
 <6af5086b.afff5b00.2aa0c8.9b05@mx.google.com>
 <CABBYNZL=1cTSCt_3Nn4HoV62Tqq29Mxi2F73CGG+3hHpdEE-Pw@mail.gmail.com>
 <AM0PR08MB5236476D29AE5CDA369BD6CFD5702@AM0PR08MB5236.eurprd08.prod.outlook.com>
Content-Language: en-US
In-Reply-To: <AM0PR08MB5236476D29AE5CDA369BD6CFD5702@AM0PR08MB5236.eurprd08.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0446.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c6::12) To VE1PR08MB5247.eurprd08.prod.outlook.com
 (2603:10a6:803:10d::16)
X-Microsoft-Original-Message-ID:
 <30fe61e7-d36f-4f02-a94a-7cad78c387f0@jwillmer.de>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: VE1PR08MB5247:EE_|GVXPR08MB11129:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cb7ff87-22ae-46d3-f64d-08df4d937cb7
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|51005399006|25010399006|24021099003|19110799012|8060799015|5072599009|15080799012|23021999003|6090799003|40105399003|56899033|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?L0MvSWdLdXRnYW9RR1BjWjdmNHdOTXdSWFBPUDFpZjN2OXQvNUFDaExYZ3Rz?=
 =?utf-8?B?UFVTN09CaWpyeXp1ZzZGbHoxa0pyeFBlL25nWW8xWmtHdlludnVxL1QvZDZE?=
 =?utf-8?B?NVBKK2FkS3I0dW1DOTRINmVGNSt3RHdPcU4yZEx5QTFibDVLUDM2Z200Y2JF?=
 =?utf-8?B?ckc3aSs1b1VSRTMrSExwT29aQzE0SVNVMW1VUEJ4b2xscjlzZGI1U0hkS3RJ?=
 =?utf-8?B?UkVGUURLSENJcFlPaU9BWTQ3SDNFcC9hc1d0a1dZQ0ttclVINzh3cXVzZHpN?=
 =?utf-8?B?VVhidkM5dlJTcDJmbndlSGN3eWh0TW9oUk9GcHc0ek5ZcWtKTVgya3FPenBP?=
 =?utf-8?B?RnQxN2haN2Q3M1ZnbWVBVXQ0eXNZY2hHc21sWTZOckVTSkhZWmVES3JvRkRZ?=
 =?utf-8?B?UnVzUGRQY3lNWlZ3RWJybTlNaS9EcWVHRDcwYjNkcTQ0aTk1ZXF0eFY4aHJa?=
 =?utf-8?B?d0JFSFhVSnhZMVl0T2c0VVhiME9GMWZBa2NtcHFKT2N2WWMwMElMSGFLdEtV?=
 =?utf-8?B?RTdGdHloTndPNVQwbzFseHhzMjVJRlFSVm5aTjN2MWlpTmlDTUFmQVVqaXpW?=
 =?utf-8?B?cmx3akllRGNEdmlsZUROK0dTUDdSL2NITzF2YzVqa1hSRDc0L2ZTcjhLYnV1?=
 =?utf-8?B?K1NYT1lraFZYUjN0ZkYwZExQN0JPV3lLRFFoNUhBYUxnN3lXeGI0SFVodWJN?=
 =?utf-8?B?a2RuS0ZTVkhsR3B2ZVM0eVMyZVVGV09MeS9TWHJaclh4ODY0YktnZnhFMjZr?=
 =?utf-8?B?YnNuby9qQ0IxbjduN2w1Q2JENkxoS3FKWHl4Y3gvQk00dmJMZVBHQ2ROYUEv?=
 =?utf-8?B?QU5rNmQzYjRrQktIWU5jNldXb3JtS1Nvc1JPMnBsQllrOHhnelBYMGphbHB3?=
 =?utf-8?B?V0tnNWswUUhTS3hqU2ROb2QvOXp1RUR5SjBQbkVVS3BTaXVoNWs4a1drVWU4?=
 =?utf-8?B?bklNMzJ4NHRMZXhQSGJ0Q1ZkYmI4cnd4N1g1QWFOS3J4aFlVcnBVYnBSY1pQ?=
 =?utf-8?B?VWRIQ0pjZThSWnNwbS9Rc1VKUWloa0ZHWXhwMHpLWFRUbjJzbU50VVpRUk5w?=
 =?utf-8?B?Q3V4b0twd0dOT0hQU0FvYUtpc2RWRnZWdGFNU0kxVndzaDlWdzhmdVVmd1lC?=
 =?utf-8?B?TThBZUxpRXBERTVFWWlJK2tRYjRSTzErMHJUaUlqTzkrd3NDckJISGdXaDJD?=
 =?utf-8?B?d3Z4RGR6cEVOMXZTbWlJTHMwcERLc1BaZWttTWwraWR6cm1ZQUVxSm5WQUNx?=
 =?utf-8?B?eW4wRkJKMjBsL1ZxZEo3anBlclVMYzEwcnV6SEFtY0dzZHIrQT09?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MXo5Z2NzckZRZVVEZkdnTTBXUkNSY1RKZDd2SXJjZkxmb0VqM1JHNHdBMXdm?=
 =?utf-8?B?Mk1XQlFrb01zTVJOcGNRSVlQMGNraTZXeE0xZjNJQkJBVThQNW1rNytsSUh1?=
 =?utf-8?B?NHF1UENFcGZPZHpaTlc3Nk5WZmJiZHNHREExMnlPTkU0RVRuaklpQzVLdVFw?=
 =?utf-8?B?TzJ6Nk9VNFI2aFpmTEhBaCt6VE9TSUN2VlY0SDNyY3NmbzZxOFl4OTFrc2ZO?=
 =?utf-8?B?UDhodVBJakh5dVYxRTMzdkRINk9hZ3NrM2tyNlRkNWZrSlhQTzZyU20wMk1X?=
 =?utf-8?B?SGtCbDlUT05NUURXNkw5MWxuUlREejl4cGNvWFdqbHh1cUd3Tk5NM0VURk9B?=
 =?utf-8?B?Z1lIMjU0TnFjL0VkSnRrL2UvbHRzV1FUVkl1YVhHYzlyOENhZ0JjYXpndWlt?=
 =?utf-8?B?M0FKdTloNm9xWis5SlhraHAwRGhQNytjNWFFSTA5QUZMQnNyZldTR1hCRTQ0?=
 =?utf-8?B?L0JFNEpZWWRSbGkrc0FYYVhhdmJmT29iS1BtTWhxdElzOUFUQXNuc3FDT2tK?=
 =?utf-8?B?YmFZcTFsbnNXZSsxRnNQSTBwS2JySXB6R1ZKcWlrdEErVnNuQnY1N1J3NTYv?=
 =?utf-8?B?NWZWUytENllQYTdDbkVZMHA3Sksvc1QxZHBzRUx5YlEyTFNEbmFsRll5ek1P?=
 =?utf-8?B?RzEwcVBwUTZ1Ynh2ckdUc0daWVVnL2thNkhNL1dWM0wvM21FVE1PTmwwVDk1?=
 =?utf-8?B?THB2RmdUdUdYeEFOc0xWbnBWKzd4QkRXNmpsMEt6elNZQlp1UUxpQk8zSVNN?=
 =?utf-8?B?eXNlSS9aMkVpRDM3TUFVaDFkSy82MFRaczdMaGVOYUxIVnVGampoa2dUNGE0?=
 =?utf-8?B?YjI0WndBc2owVHdVZnh4ckRLN3hWdEtuS1lndDJVUG1PNGhjODVjZXVZUDZ5?=
 =?utf-8?B?Sjk1eFMzK1JaNmVzcmw2V0hEMS8wNWxwanlCOTRZM05maVpnNzB6ekRUVVF6?=
 =?utf-8?B?WUtwcWN6eHA1MWIza01jRldmWXNqbFk4V0YzM29DS2VqOWJ6bmZ2T0VIaTBS?=
 =?utf-8?B?a0svaUpEM29DbGlHaSt5V3V3cUZaeGc1VFNsaVZHcEVEazJjbzVWR2xOYm9j?=
 =?utf-8?B?clkxajhvS0J1ZU1HWjhUb1lpdGM3dzZxMm5LMVBVUVl0VU1WTUtpcysxTG54?=
 =?utf-8?B?Ujcxb1FaMWh1YjhPUW16REdZcUwyQkZoQ0pLTnNCMzJjTXBvN29qM3E0K3N4?=
 =?utf-8?B?WkN5YldYZWhUWTRlS0hPS1lzMVNlak1aTU5TQW1ZWHkyVUp1RUJuMjd3K2Ny?=
 =?utf-8?B?Z2hDUjlPSVZSd0RJbkx3bktrYU5EbUFoVlFLaFlpbUpMVml4bFlUdlhnQ1Bh?=
 =?utf-8?B?VW5UZjB5UU9lQlN2U2VTQ0RITDh2SWdyaXB4bURueStJcFB5bnlvazI0ZytC?=
 =?utf-8?B?K2JDdWlmM2Z3LzdheU1QTjQwSXlSeTVEUzU2bFA0ZjhPRUIwdExqbEwwWnd3?=
 =?utf-8?B?dSs5eEpSdmx1MW5EaWQ3ZjBBc1R1Z3JRMlZpSWw0bGNrMllSYWFmLy83MmNj?=
 =?utf-8?B?cS8yNFB3Y284UEQxcGJuOFNicVR6cE9wQUdnb0xaWDdxS3p0UWRlQmVJbGpB?=
 =?utf-8?B?bHA0WThlYjFhVUlSckVUOVJrZUpQcEtWWWJWSTFZRmg2a3hndVpHMlhPaVIr?=
 =?utf-8?B?N3VZS3ZpR1BGcGEwM0xNclcxOERoU2QzWXJSSVpxUXZVcjI2UWNEWHQySDJ5?=
 =?utf-8?B?TEZvN0xxR2VTYi9IR0hqMVVDamtZeUtLSXQvMmZHVmJUM2FEYXRsbi80OTlB?=
 =?utf-8?B?K3JLOXljNGNsTTN4QXZZYzczMmtSZlo1QnhzRDd1YWpyTkxoTmE4YW1rMHhQ?=
 =?utf-8?Q?obwtY0SDkxp0oqHtesU4IeBm5gSqqd/uWU2Wc=3D?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-fbb9b.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cb7ff87-22ae-46d3-f64d-08df4d937cb7
X-MS-Exchange-CrossTenant-AuthSource: VE1PR08MB5247.eurprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 21:06:36.4910
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR08MB11129

Hi Luiz,

gentle ping on this one.

On Thu, Nov 12, 2026, Jens Willmer wrote:
> So I think this is a false positive, but I cannot test it on MediaTek.
> If you prefer to rule it out by design, I can send a v2 that drops the
> btusb notifier and does the flush_work(&hdev->power_on) in
> hci_suspend_notifier() before hci_suspend_dev(), as offered in the
> notes. Tell me which you prefer.

Which variant would you like to see? If I do not hear otherwise, I will
send a v2 with the flush in hci_suspend_notifier(), since that avoids
the question about the btusb notifier and device locks altogether.

Regards,
Jens
