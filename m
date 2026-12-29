Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798581108;
	b=zj6sza7a0HsGg0nhHzWwnypVFKvYUWyFFzhm4tuh4YUwjJhg05evh7xNbwJ/aC9NoMyS
	 8AE+EMcDUcmN8pIH/7UeL406bOvOZbqaW4Nc6FEjZju6mK2L7dTpdVaBH2g4F9c9IfvrE
	 v+i8ra8kRXs4v5HQtSIPtKzUWnaBsgJ5gfEZyAEOKn+Quei+z8DsBDSFOB0FPfuIzKwf/
	 5JZiO64yHzSgK1T9HZ3aueffENyosb3bdR3O51RsAGEGcBOd+ejohXhVmAAbPWZjYJYxP
	 dA1F3W4RONXTd6eVAIs8dNW2oORpBbTWjIzh7nqoCeI160benKsn+ZbUCdrGQ7B8jzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581108;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SLBlob-MailProps:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=fJf1huLgn52unhCzI+qz295TNHZhcqcBXZa+QQ4Sw/I=;
	b=HxssTYz/q2JKv9zL5Q2pe5z5LCq/ZdjFIob/JGNM4qf1v7WaOCun+MTPdG4fxcC4lbTG
	 Gw36B7fE4oyM45BalXorHFXowFIetnJBlUuDou2RgZh1Lz97gwpLGOQuRhn3A7sPj9uTZ
	 qll22K11g+sdDYQDX7zb/fr3F0dc5bRU56TVjm2w5jXdqzruxgXvexxZeg0IK0WewtVat
	 fcNcgITVbq9dWS1sk102kUO8CXwkSoq4o+Ixl1TnU3jsBXIs3fjskAwjbN/6DQzu57VgJ
	 9JP3xVAed9PDqVvVLQ2V3MFkK2a0H9cH5qajz4pzLpb7qh5q04f6yvZZQFl5ekucoSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="P/Efepkj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.31
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011031.outbound.protection.outlook.com [52.103.39.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B06606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 21:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0B06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=P/Efepkj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c3Eibujx5yVqloHqOORoK8aDE2fsQZxnDo4ziDk1VT31zbC4wh2DsS0mMdNM8tbIsBMOYXa6V20dtgla4HxaDH9NfhG0PI+3qBOiEx/c/Moy3n4qbgI/TNr239KQ+Dxu/duLh42J4unLtRwupBc9u5rGVKQV4mSA4TKyROG38o4wMyCvGxZePj+aPyo08EgK6fgxyeB2lBSyfYxTAf71AFmtuQfeVqwHcbGuURBLSLCrTC69nNF0n6tErkA3IqRroZHB2II6GqFCYKYUWRm9V2jZKh/WL2VGeocK66XWWSScMJB9Pp7rNFwxJcQc2dZUV+uFnwNL0U7KxzhUEyo5WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fJf1huLgn52unhCzI+qz295TNHZhcqcBXZa+QQ4Sw/I=;
 b=LudQi0Takg/sDxfV1tXx7tEu8OzKHLCFla9t36gzcLQju8p4ZnwKzTnTYoqZXDxeMrWm4Zg4iWNTe5EvyifLgQqKHBKYyKk3KH3ZUjocl17QzR6w5nklqAXJMi+u72UxwMXmu2kCsum1PGpR9n0uurGHNFkiCJZHCnC1A9/HAO/UpdHcNeQQzcnmN5E3IhmzOZ58zgsVGCkcrO5OFaYCAhvX9635KJLmkzDBuqLpNuN7b/HsO4STPPRq1HlKF0ypr6pWrQS06/lQJ6Q6q7kg0Oe7oxVveDtqRFwYBCS60yQVOBLvWmBPU2G5AtY3jG4dKcg5cyOBxy9/jnjmP0nVpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fJf1huLgn52unhCzI+qz295TNHZhcqcBXZa+QQ4Sw/I=;
 b=P/EfepkjS6IggeD0PiwA7QnvPomhxgdz6i7sqnKFMU7tqgKRhb9QhvXc/kXfsyDz4/6aAm/ExbZx53yI3uL7wIPCfzlx9AJAFxdlfptBtnQF1deDmy3PGRrleha7AV8ykR72TYTQ0y236UXjMpfFtn1srda5u8+WrQbZYTsfqy+KDGV34hUbSMlJG9szTd2t/yaKvtzJxDLg3NsYSMlpeOm+6jXlUOD1A2MqGtOF3JcOin+ifCGxMNMI3ImaZQARKUMmTdSGG4CxGyjmA3Up6Dq7/OA8I7EokIzg26AlbJ57bFzGcv4FR0LvCO7Xd0VuLsNLtokaB2geF991BGlC6g==
Received: from DU5PR02MB10474.eurprd02.prod.outlook.com (2603:10a6:10:51b::12)
 by AS8PR02MB9718.eurprd02.prod.outlook.com with HTTP via P2P; Tue, 29 Dec
 2026 21:51:45 +0000
Received: from DU5PR02MB10474.eurprd02.prod.outlook.com
 ([fe80::e45b:8246:bc08:6e33]) by DU5PR02MB10474.eurprd02.prod.outlook.com
 ([fe80::e45b:8246:bc08:6e33%3]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 21:51:45 +0000
Message-ID:
 <DU5PR02MB10474DB7D9D029BDA3E00BBA4D921A@DU5PR02MB10474.eurprd02.prod.outlook.com>
Date: Tue, 29 Dec 2026 22:51:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] MT7925 Bluetooth WMT timeout on Framework Laptop 13
 Pro with firmware 20261126113256
To: Dennis Soong <dso2ng@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, linux-firmware@kernel.org,
 linux-mediatek@lists.infradead.org, chris.lu@mediatek.com,
 sean.wang@mediatek.com, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
References: <CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com>
Content-Language: en-US
From: Felipe Bustillo <felipebustillo@outlook.com>
In-Reply-To: <CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA3P292CA0014.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::15) To DU5PR02MB10474.eurprd02.prod.outlook.com
 (2603:10a6:10:51b::12)
X-Microsoft-Original-Message-ID:
 <ab4e040f-ffaa-4571-98b8-8047e735919d@outlook.com>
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
X-MS-TrafficTypeDiagnostic: DU5PR02MB10474:EE_|AS8PR02MB9718:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4e26906e-4696-400a-b70b-5889604fa828
request-id: 3acd4da6-3ec8-41f7-dd23-08df65f5ee58
X-MS-Office365-Filtering-Correlation-Id: 3acd4da6-3ec8-41f7-dd23-08df65f5ee58
X-MS-Exchange-SLBlob-MailProps:
	vuaKsetfIZn9IFDOZRHBr3PkJ6iE+FIkSyy/WKMyyEy5YJsHLnNVoEg79jrOCK9MYYiak4+/3i2SPhniuanBevl1iKVXANGX10DTxLOlKYTrEdDGfaMFsg5eEXN9sN8mEBxeftVKRJtMjstP3mDAmq8AKmUJ7WSgHIFS4nG4aHGZ62LFkdSJ9Ua9rxI8y/YVycUavDobFWC39S7gRRsSdtMSDQ0zPKiamMWMJZgHl6FeBrNwrl/HptY2SZrFgPYm6K05ZvPegMKKOoKVoYdqmssm5K/yGahmXnMR8FQ4wNm5V2OPRUjmPQgPCUsAB+YJfPMVC8rAw8jAc8leLmM/2HLabzlAGJsWpqF13Vm0UJl3vpMFXr3KK1ilyZ002RazHTji7p4GU2QFXgrR7ojNQG9jZMovwLoxosfVwiy7PfcD1ns11inboC/+VE9ArqlHSniv/K/3VOuluk9pFiRfTqfbUG0N1sxphFqCvK1+xRoH2vNaXzRml/86gCS07/QgknOXgPuuo7TK2/bdv9WgyQcKSxb9ocxCcp7ElNMq2RaEbFzPmD7RRAqulESfeuCAMz7TMm+ZrC0Ee/FTcUM51+iVXYq78HIQeLS/lzm7p9XovFm6UjGnFy0q6V0TerW3wonkdJGudUtqFPgXk/QgHjxvyw4cEDTOcy6BXk9YuEztoFJcwL6rF5FTqeql6Is7H7rGD8xZDsfa9YsUqwgsI+jni41sR0/No7Rcrx0+W3eV3fCf7/LfYPWvhREAsgWWv4ztt37gtK7TVi6q+mZT73UTgR0x4Htud+yc+4UdtXuEkdTpuR/rSo+kpX63aRMd
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|15080799012|24021099003|25010399006|41001999006|8060799015|19110799012|5072599009|6090799003|51005399006|261223233016899003|40105399003|1602099012|440099028|3412199025|10035399007|4302099013;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?Vkp2YlcyQW1INlZvNTlad2QvVDZ0Z0lTUXpqV3NySzcxRjBwUXdZdGZ2a0xi?=
 =?utf-8?B?T1ZhYW50OUZ6WnR1ZUVRNVZ5OVJtdm8wS3R4UzNGajJBd0QxdHlubmxyWFNZ?=
 =?utf-8?B?ZElyOVZkS21SVmIxN0lwVzdUR2xUZDBRMmErelpESjQxVDVQVDdOSG9nNVF5?=
 =?utf-8?B?aXB3d3dpaUZsajhlUE1CSS84b3JwcEdneDE4OU9wTGFaaGw2dXRBdnJrdVB3?=
 =?utf-8?B?cHN2MlUyK3pCWVNrK3VTWFFqSjY1WnNvWUpXMVlacVQrUWlHM2xnUEcwUVBJ?=
 =?utf-8?B?QjFhRXVqSkJZTi80MU43Wks5QWNvaWFYTGZzY1FmdGlMcXlpTXZKbFhkclZ1?=
 =?utf-8?B?WUZFR1I4b2xub3JoTFRYbjcvWXVhd2VOOHBuVVNDUGJLZHRRalFHQk45UVJp?=
 =?utf-8?B?TGtDcjhwWHIyVEgzZzRRZzNmTW9adFhpb1ZlUklFTkhwWnRQTUhiR2t1SUFP?=
 =?utf-8?B?bThHbzhQRTZsZVNrK3d3VnQ2ZE9HQVlpeVI4R2lESS9xSXZoOWpSL3E0TS9p?=
 =?utf-8?B?YllRZ2k5VjVjYmJtSVFOV091Y3p5ZUlVVFJleG1JbGNaMVBwZ1IwWmR3Q2hi?=
 =?utf-8?B?aWJpWndQSm15VmhocEo3enlxS05IV0Y2UHR3Qit4WTYrdmd1S3V5ZUJtY1Q0?=
 =?utf-8?B?d2NJUldqN3h6S2c4eFpCL3MreXlGdzZmSFMrbkhJa2tpVEJEL2pKUWZqNHpE?=
 =?utf-8?B?bURoN09uTTRUcTBMN1FHZEdpQTdXQVBWYTJNZnk2K0U2ek5BRmpUVEdjeWRa?=
 =?utf-8?B?aW43U1BGSUNIMDFQVHlkQjFKOGpyczhrdEJZNENGdERzSlVwWjVwQkRQTkIy?=
 =?utf-8?B?S1ltdmhyNlhLTHNnak13MlBjVWRVWHlBMlB5OGV6R0dlZGxlQ3FjNXdLZUtV?=
 =?utf-8?B?UVVNVmtBYnR2VmlVZkpzOXRZZ1ltdVIxOGVTTUF4Rkh6cFlmSW5CTmlRYTRp?=
 =?utf-8?B?QUQwRFJGNXZ2dmRjM3E3Ym4yVERzVzhPc1BWRmw5Wm1RRTZJU1l2a3NTQ0Mr?=
 =?utf-8?B?RjdOYjBZOGZGK2VpbEY4WVQzeEZ5T3poT1hjUk9aTXJ5SFJ2d3pZS29mWWov?=
 =?utf-8?B?UDZTWEtzSkNHakcwRkZPeWdWVzhpMUs5S1dYMGc3YnhXZXF4b2lPSzhUclZG?=
 =?utf-8?B?SkpGTDdNSjIyMCt6S0ZBOGJlQW5LK0RaaDErM0NrWGk2R1lVc3hyc2JhcEIz?=
 =?utf-8?B?aWhRMzJTWWg3WlBoM2JwdkwzNEJ1MlE4aFN4ZHlxNTVqeG9QUUw4ZjNOZTJa?=
 =?utf-8?B?bmR1Mmcxc0Q1QW5TZE81QVV3V2Uya2NpbndER1oyaEpvN1paRm03UnFaTXoy?=
 =?utf-8?B?WkszUjM3ZTN0WWthTXRGaDl0QTBKakt2Rm0rc2xFWUdRMS9sY0FoWGtJM002?=
 =?utf-8?Q?qHdSSphjuN19H9ZbRtDGuP87BJZqVmDI=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MWQ0RDhrekExWkYvMjBGcTQwa1FEdzNLL2ZHZENhcStCek1NazYvY2NCdENP?=
 =?utf-8?B?NGtnSTVCQ3lkNU1qbDE5VUNqSWlxZm5zUFg5Q2wxUmNKMlFJM2RZNDErZm5F?=
 =?utf-8?B?d2doalJGNFlwL1JyR2JKZy84Y2xDZGEzSU91ZTdwYlpDR1JINGpWeDdjdFdn?=
 =?utf-8?B?d0FvTzA4WllRb0JNQTVod0J0UVZBSXlpSW1vR1FlUjJiK3BHVFRucVlkdk1L?=
 =?utf-8?B?ZXpoZldyTlNWQXpsVURBV1hxTVVUUFFlS2I3cDhFazBjenA5TWlaN1VJOG02?=
 =?utf-8?B?My9kaWU3Sk9iRWVRQ0QyNHR2aERoU0NQZjBSY1crRFFkUEE4QXZkYVdndkNz?=
 =?utf-8?B?N1krOFFLc2lNQ2ZzRk8xYkVlalFsTzRuZnVCRVBXNzE5NElQOG1wTXRybVFs?=
 =?utf-8?B?QzBPODUySGJpZXU4K1RYNHAzbks5VnkwSExZa1duQ1ZtZFFKUngzUkdkQ2hp?=
 =?utf-8?B?QW92czlMMXdZVXJKeDl1L0pLZ091ekVWSnZpNzBRZEdncmkxS1oxSHBoREpv?=
 =?utf-8?B?UVVCaU93bEt2SlROcHoydm1MZXNGbVBoWTB0V0hraGVrMlhOci83U21TN3dt?=
 =?utf-8?B?WTZEVWRHNXNRVE55c0Rzb2laK2dBS1BKTDlxQzVrZFVBaG9sMXhBc1BMQUpm?=
 =?utf-8?B?TndJTldxTVo1c2RDM1pRdUh2cnplb1A5TUtrN3plOEE1Z1V6Tno0LzJxU054?=
 =?utf-8?B?VmV0bzFSMEx6ajZsamZVa2FrNzMvV2pyalhpYkN1L2VQd29pV1l1OVN6MUFP?=
 =?utf-8?B?SEdTSkpsSWdoSGdaaHdLR1YwTkhZNkRJMFNxQ2xUMVhLdGtuUUtFSjA5OVV6?=
 =?utf-8?B?Vk94V2syNTc4c2tNbHpOWlJMODI5bjNqVEl3cWNPSDZQVnlVOVNzZDIwa3gv?=
 =?utf-8?B?a2lBWGFKcy9LT3o4ZmRiWStlV1NDTTh4QW1HZWxVMG5JRjkzdSsrWmdESzV6?=
 =?utf-8?B?cFVxU2lpZWxBZ25Xc00yaGMvOFFhNHAwYXhpa2tFLzRjcklMN0lKZXp4ZG5o?=
 =?utf-8?B?ZlprQ1FIU0g5UllJVjZYMnZ4bldJRUMxOEZTSzRaZmFLTEZIYzM5MkNrcWRQ?=
 =?utf-8?B?cnVDd2V5ZzZNWWx2S3pOWis2YWR2OWt1R2lPcTAxS3FsdkpEaVhld1VRRTky?=
 =?utf-8?B?L3BTNTNhbHhod0lwZTdSY2VXbFovaEJCSUFaMnhYeVhOWFlKL3JlcEtIUVhR?=
 =?utf-8?B?Q1VCM2VpN2RyV2g4WStZVFZ5YUtFR2Y2ZjJ6NTBzQlo2TXVBR0wzdlIrOW4r?=
 =?utf-8?B?U01NZXZMNWJvVmEvRzdTcnFBZnJLM1lpcVlNUzdpODcvSSs1WTJPMmg3c09p?=
 =?utf-8?B?TDZmcm5QdUY3c0x6bm5neFQwdlp2UEIzNlo4OFdBOVZYaDd6K0dVK3pjUFZN?=
 =?utf-8?B?WlhxdjFQVWtBZ2tBeU96aGZ4K0haSGNvUDRKZmZ0SXV4MEJxTG1hajFLQWxS?=
 =?utf-8?B?NTNJRmhnY1RoRVpTUUVRUnMzem1pYXhzWDZaeU0zOWZ3cVNYKytVVTVrRFRt?=
 =?utf-8?B?Qno3L2o5R2JTU1lTMkJHR0lpVXcySElwQkdqVVp6N2QvNzMxT05zWDZzdkxv?=
 =?utf-8?B?V2F2MWdPbVNxUEtTMDVqS1lTNExwTjZxc1lpZXFJcG5ROSs0emhIY2pWN1U0?=
 =?utf-8?B?S3dDL2ttc0laZllPNWJURWhYeVFGQnUwRUM2ZUtvRDJtbGJkQllUMEVCNnQ2?=
 =?utf-8?B?dVBjaTVBNkRrSVB4NUZYWWptYmQxUDVMdUpObHV0aDU1Qlk5clpKdlBsaElq?=
 =?utf-8?B?dk1UK3Q4Y1N2dVdUS0NlVkdkS3VyT2pQVlhXRmk0eDAvTUw1MC9Sb3VSOVRR?=
 =?utf-8?B?UjJ2eFpCakZRL0lmV0VrMW0vSE0yWXE0M1BFYUdPMS9mSFNhdUhxQmRocVB5?=
 =?utf-8?B?bThaLzRTZ281TlFab2ZQa2pXK08rTVUvWTFVcXlTMUpqMUE9PQ==?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3acd4da6-3ec8-41f7-dd23-08df65f5ee58
X-MS-Exchange-CrossTenant-AuthSource: DU5PR02MB10474.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 21:51:45.3079
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB9718

Hi Dennis,

Thanks for testing this. Keeping the WiFi firmware unchanged covers the 
part I had not isolated in my report, where the package downgrade moved 
both.

On the power cycle: boot 2 in my report was a full power-off with BT 
firmware 20261126113256 still installed. The first initialisation failed 
there too (-110), and the controller only came up after a USB reset. So 
on my board a power cycle alone did not avoid the timeout.

Since going back to the 20261124 MediaTek package I have had four boots 
on the same kernel (7.3.11-arch1-2) with BT firmware 20261016233221. All 
four initialised at the first attempt, with no WMT timeout.

Chris, Sean: is there any debug output or test build that would help you 
here? I can test on this board.

Regards,
Felipe Bustillo


On 12/28/26 5:03 PM, Dennis Soong wrote:
> Hi Felipe and all,
>
> I'm following up on this report:
> https://lore.kernel.org/r/DU5PR02MB10474BABE37E0F77974BEAB42D924A@DU5PR02MB10474.eurprd02.prod.outlook.com
>
> I saw the same WMT timeout on a Framework Laptop 13 Pro with a different
> MT7925 USB ID. After two warm reboots the controller was still missing.
> It came back after I switched only the Bluetooth firmware to the older
> build and shut the laptop down fully before powering it on again.
>
>    Framework Laptop 13 Pro (AMD Ryzen AI 300), BIOS 04.02
>    MediaTek MT7925 (RZ717), USB 0e8d:0717, PCI 14c3:0717
>    CachyOS, 7.4.0-6-cachyos throughout, BlueZ 5.88-1.1
>
> The first failing boot showed:
>
>    Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261126113256
>    Bluetooth: hci0: Execution of wmt command timed out
>    Bluetooth: hci0: Failed to send wmt func ctrl (-110)
>    Bluetooth: hci0: Failed to read uhw reg(-110)
>
> Cycling the USB port and unbinding/rebinding the xHCI controller did
> not recover the device. On subsequent warm boots, USB enumeration
> failed before btusb could load the firmware:
>
>    usb 3-5: device descriptor read/64, error -110
>    usb 3-5: device not accepting address 5, error -62
>    usb usb3-port5: unable to enumerate USB device
>
> I verified that the decompressed Bluetooth firmware is identical in
> linux-firmware-mediatek 1:20261224-2 and 1:20261224-3. I left -3
> installed and put only BT_RAM_CODE_MT7925_1_1_hdr.bin from
> 1:20261124-1 under /lib/firmware/updates/7.4.0-6-cachyos/mediatek/mt7925/.
> The Wi-Fi firmware was unchanged for this test.
>
> After the full shutdown and power-on, the kernel reported:
>
>    Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261016233221
>    Bluetooth: hci0: Device setup in 1660005 usecs
>
> bluetoothctl showed Powered: yes. I haven't tested a full shutdown
> with the newer build still in place, so I can't separate the effect
> of the power cycle from that of the firmware change on this machine.
>
> Thanks!
> Dennis Soong
