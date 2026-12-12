Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797074777;
	b=s1UFq218Dro6qlbj88gL/UnKayOuzydSqgOfm//zUaOkGUv1T39QhbffjlN4YDhDG1Dy
	 mmYmg336Dqpn85Jb15t6fT9y2Mx7WVRzQYK+fmdInK2zyUZq4Ca5W+JMyOSPKipRLvy9u
	 NwC3+eHduwq0NyF8LrbXoLtjFCsP0FYodAExnHR8hS4Z3dJnkBY+nusMKDo0h9uN0Ono7
	 TyeTBG4s5WBBoYJU8CHXVmNZJWlXiRa0xz4JjVdmn76QKPszwHZI+TZqvlSAoNflyiWMZ
	 MjVTcViRbNUGEpusX+/+ZRVP1JJOZUH8V+mQ/Wb4BOkq7w3cITRHg/S1jL/GXV5nhyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074777;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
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
	bh=9zCOoVgpjhv++pmPrzwLvNrXNZiZFjEhMJID4DzI0/c=;
	b=iOKewGMOLoev1HD1IqIAYMljs27W3cChJET6CfjeK7iTBArOmaWA3LKcePwo/FEa1zhm
	 dWHjvhMXO0JjGGX5Epy0QoexphrU5l27w1EdbByHl+NTOmaUxGgluIN3xCbmxyDvjQXSY
	 ihYBkrloVStuiqUkwiYokpbzHpWZsGa5TNMxUMU7u+K8JPMMzeEjGcKiVW3jslqP+VQnj
	 5yFa9H5equz9I0fmVGbCOQI56fdeAEc5H7LuiNyciz1AWeloRUsts0a6OcbslN10LKHbY
	 H/Eht4CCFCmq/EhOWpKxd4FYkUC7l9lM2I48d518KnlMaNnfu8EMx9jcA2seZvk5OVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=tAS93YHY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.83
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazolkn19013083.outbound.protection.outlook.com [52.103.33.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799B0606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=tAS93YHY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x7getzKyMgzrnHBwrFbcduxvwnFzDsFFnNGmY7it5kPuQTuP71Hpr7Ac5d+nwSmRJl12iDiQ724RaAk/2ceEWISkyjr50N4USQzgj1iGTJe2M3JjAXud/X2KW8oHXTj2iw+lul2fvPHVrMy7eMJ67+us7ScwH6trOb5wShaM0G6mJaFgxIIrHeZO3HzvQzMLHwbUuwac8v6Nkz3whLfkoegIrli8WPAod9Uwmn3+Ar3hNz4pcNvnt05G5B+GvgcDTnsNar1qfBGdczjbjOGfur90rhopnJhOzVI45/4siZZU/jwtAVU0WtUBRNsixq4h2FCzewyRkHbFlK10JsqxZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9zCOoVgpjhv++pmPrzwLvNrXNZiZFjEhMJID4DzI0/c=;
 b=u3kGw+uSCDU37Ad/q1fv5YjpDuXa4Vv69WlW6ILOKwPBEBdn+wzWKcNdMV4RiGOnXSHqOy7+bIbncH1jw3VgTqBujgQ7k6B6ZoxBpcRKen8VVvGrI1dgUPzczjWLErCvZx9XGVt7yRtxoc8RUWu9R9ALnet37zoDogwy+slKziGdCaJBdyD/hxevMXonkiH9o7Q3aD5lNuoPM5ZLRKQIiGZzGw+HN/i5OBMNLcJdIDLahtdtxSYL6fgnJ/AsJtGinpKWfANpu75UTVL8XAeTejTZOxGsRLEsDMCDM1EX76y2fTyzRQBPdoLnfNT+rAV18fgSQYF7EN+SkpyXV4plqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zCOoVgpjhv++pmPrzwLvNrXNZiZFjEhMJID4DzI0/c=;
 b=tAS93YHYmVwzoCFAW+5D/jUpg6uOf+n+KrMDB2Dc6WTswnfgL/q77JeDlo9iOOa0cBfdJ1yNXjaw04wd394sgh9t6pbGFI9gL5QHkigix/AdDzy+QDPWqyQytjku4SE47ql2dYPworON6jKqtyiEwrrZNp4AwZx+Fp3yiFOv4LBnm0xN0zH62Z3boO9Gva/Ovxi6JSzLu4Y2tkNfkhS+YX3bprJr8hltz49swTNoKnLl1uS42NYM2zoRZYdiuEOSrwIJbA5S9FAUuS0fkDkelPeKLOBsCq4DCR6sh4d7xEV9OmuSrSxENMpAjf/JSIDJK8Id1OTzOdpMPlb5Yu8wgQ==
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM (2603:10a6:d10:182::12)
 by AM8P193MB0961.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Sat, 12 Dec 2026
 11:26:14 +0000
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2]) by FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2%4]) with mapi id 15.21.0688.013; Sat, 12 Dec 2026
 11:26:13 +0000
From: William Burton <will.burton.linux@outlook.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: Re: [PATCH 0/3] Bluetooth: RFCOMM: bound negotiated and received frames
Date: Sat, 12 Dec 2026 11:26:06 +0000
Message-ID:
 <FRWP193MB276007605C3ACAC141E32494A2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
References: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0485.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a8::22) To FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:d10:182::12)
X-Microsoft-Original-Message-ID:
 <20261212112606.1190-1-will.burton.linux@outlook.com>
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
X-MS-TrafficTypeDiagnostic: FRWP193MB2760:EE_|AM8P193MB0961:EE_
X-MS-PublicTrafficType: Email
client-request-id: ca78529e-f254-4929-a864-e6b2d4e3d925
request-id: b723dcef-9f91-4b4f-5766-08df5842bae8
X-MS-Office365-Filtering-Correlation-Id: b723dcef-9f91-4b4f-5766-08df5842bae8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|8060799015|19110799012|23021999003|51005399006|25010399006|5072599009|15080799012|37011999003|55001999006|24021099003|260925184616899003|440099028|3412199025|4302099013|1602099012|40105399003|10035399007;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?EwCodLzkSzqYvMM8GvL3K528VR2cKXx3lRRgH94XIj6rpMyEYwhRYyZ4UdIY?=
 =?us-ascii?Q?nU8MYlZe7qDf2Tuqg0C3hjO6LDqihl5cPaRPC0qq9ewnXGg6antyWQz9TRsY?=
 =?us-ascii?Q?MpgNOsYN5u+EW1c3yPkXQKFFJWtrdlT/BXD6lUTasfJDJuR31G4+O2a1Duj/?=
 =?us-ascii?Q?iaAUEGedQSHYJjaq8J5CIkMzNCpng2UOxGglvGb56b840TAel4wpJFwZ3ZfO?=
 =?us-ascii?Q?pciQ+pA4Lp6LOGF8773mi8DGg/QKj6G5tTQeF1qBwudRaVVUSjQB9sw9hKAe?=
 =?us-ascii?Q?Qtzk2qhdzZJc4XrJbsVj6MzliqZuYRK+/GDlmvqjaBEHrNsxnwvu/U/WGAwN?=
 =?us-ascii?Q?TvMdd3qzZ9Gw61A7mKX1TAwUdBBNGszpXdEQdGbPHC9f967bGhtARtfohA8U?=
 =?us-ascii?Q?BLZDF7kMdRCZi5mXmHu/+hSx6B756SgEkMxUeLPAtoxOjNX48fXK6lRpWI9d?=
 =?us-ascii?Q?Oj93CdtTR7A7/t/N+79vkQPOKsMCeId9xEPbI1O72b5kBbvWBSX3Lx+XgXeE?=
 =?us-ascii?Q?VUYCshlrAZmX1wfQi4G+yYSeoap8iJq/de4EWEJc9D00ECxHaIZExp6wmR8g?=
 =?us-ascii?Q?xqlSXaIhHDITWCKV/T88BRGC1b2V4FoBQmj22vvS9csoq9UlxFSZQl4LQRf1?=
 =?us-ascii?Q?e8GUTy3fPv6hq7lm8SIeBEFqko5RKSiv210tSJAS0ZnyVaE5UWKs7j4nBSNy?=
 =?us-ascii?Q?nwl+BXn4yno+2id7WamNOwknPLuNLtvQJ0zc3b2moHGAJmWfcmgLqlMgyQm4?=
 =?us-ascii?Q?rH8se5sEPCFhOsNPGvWC7KA5bdfXtXNWfJWgUfLKIV0rV5ju+hJsZdA/epKq?=
 =?us-ascii?Q?GXZYVPBHP8tI92G0vdbQhGl/skvhsh68IC5FixusxKhjgITXE7/a0R7y4MUp?=
 =?us-ascii?Q?UKkfIPL9wCG8pqplupppD3li1JUDqper/gwc5VHtjkFTdK2j7CsmhkSArEOB?=
 =?us-ascii?Q?yyH7gW8Gehp0R7YG71dznPdl5f/jXDytt1sLn6nC89/z7tXDK2TRTU5uJO1p?=
 =?us-ascii?Q?39y+W5mCovGAyu2at3jv7ylDrxqI+REKzHuILHFbTSXVork=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kzpf6jLRFPDQJQhT+cvhfr/uV20yEKxlM+oGxcW3UBrYK9lEp15gBR0RQUFo?=
 =?us-ascii?Q?ppZmA5LPgNSEKagr3L56BR5Nnc6E8m398JddtkLjaiayH7KrHdCwSrlpeQlY?=
 =?us-ascii?Q?5nbaCY9nG25PBvJUYJ9vF2RWFkRPVKWC92290GVXC3cHrLI6Hhebs10/BcYa?=
 =?us-ascii?Q?KiK0cY4s/CiG8m0i9qeaIejzVyIkzov8amirSpU1d6VKSHQjJEZNG2MMtD8l?=
 =?us-ascii?Q?7H3ze0i4WFMhopkOgDzuZQ8lbMkLiCYXBKXa0Ls/X3kE9oUgCjNgYrrOWmd1?=
 =?us-ascii?Q?Wv2itLXEDREvnBWxmqN05rgizxjNB+Y2vk2/7adGrVhJcfDGBr/9GUA1Ni0C?=
 =?us-ascii?Q?X12DkKfwa7WuaUps2xYEs3bwPhMLeOGcdNQwsnpn7mCe6Koxn6U6/z1fu0NG?=
 =?us-ascii?Q?J33Dl9S0a3/qC7FkgETSyWV/MN/KK3uOz1hx1KIL94Ckr3Amou/KpnBFTOeU?=
 =?us-ascii?Q?Ku0p2PewM3LalIFmT5ETSGLz//YlG3rE59LFSKTbAJDa6Go6sZyxModVOxlP?=
 =?us-ascii?Q?BJQRVE4uZXzQum8U9dG6b8IREVW66/2Fi1z2N2w2zao0EdebWCE0nETEy2VO?=
 =?us-ascii?Q?5XFQ+OOSIMspueoewEfNr75YGIrwyV9+tWIx2cMNA6cDzwspm1iiMTNOSaPM?=
 =?us-ascii?Q?fPyeUOMwVA6NoxpkU6xvD9JlBaygne1uwZpt2NUIwOEQh8hBROyT5+v3+gjG?=
 =?us-ascii?Q?eDgUNMKE3P2y756rlk3lwAwH02rXCALr/SusRyhTmLBEtS6dsHpMW4rPZsJa?=
 =?us-ascii?Q?9hBEdvp++73p1yY6cOODsD0dj3sn2LNqbWyyUki6QK8mlSCSKMpdNO74d9tv?=
 =?us-ascii?Q?6D1RbDCgy6iZeXKaPz2rjz7eWhFL9atfHVNCdgIs6BHQWnjz4JZtR4Vvhhu2?=
 =?us-ascii?Q?ooofJmoT5kBZVM/HzvXDCF5whBmY/ukgz4mmmaw92ueBCkPnah69/O7hXLHL?=
 =?us-ascii?Q?9wf7zmZevIUCRkA6WZE1pGERYTjiZfVUdCO6WhL1qN8FOXBWO53PpK5dZI+N?=
 =?us-ascii?Q?wyD0C9V4JRnJ0Mj3ciXHAeGIKvlu/LLFXolehLOI3XKn6FUrlRR0GjYYTsGO?=
 =?us-ascii?Q?rjYI0YUN6UUMfuwUwoDaYW2m5kI1ya5o2UPPslKmiIHDU4QuYP+Q+i3X9flB?=
 =?us-ascii?Q?DQ+RJrhA/srj+qIzyB9EAjidXEy9JZvnXzFd32pqYWtIlMnByYbVp7DnrN2a?=
 =?us-ascii?Q?Gs4MkMG3z4C1xyzYU9r/9HX4aHwtWXN69kRCBlEMV4wpF3OtFFESsw6j9zJZ?=
 =?us-ascii?Q?q2F3UrZ+fOq9BVuHWn4XAlWU0NlxoShNDfWpoKUFzbjPSc3syClMKfyj2Wem?=
 =?us-ascii?Q?YhLmo1vWQ5sN2BuKBTI6TawYK5r7KqLCtl2j3/cPfkN4gi+b7hwPBl5BtPqe?=
 =?us-ascii?Q?PaMdUth3QP1T7ZyoEZ8mZomRf5N2x3RZ05O7qgZ3gdmbtBCynw=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b723dcef-9f91-4b4f-5766-08df5842bae8
X-MS-Exchange-CrossTenant-AuthSource: FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 11:26:13.8921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P193MB0961

The two rfcomm-tester read timeouts come from BlueZ's
bthost_send_rfcomm_data() advertising the RFCOMM header as payload.
Patch 3 drops those inconsistent frames.

I ran the stock and corrected BlueZ testers against the same KASAN
kernel. Stock passed 11/13, with the two reported read timeouts;
corrected passed 13/13. My cover letter's 39/39 result used a locally
extended BlueZ tester with this helper corrected. I should have made
that distinction clear.

I sent the standalone BlueZ helper fix here:
https://lore.kernel.org/linux-bluetooth/FRWP193MB27602CF34F84E1E3AAFADCFCA2522@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM/
