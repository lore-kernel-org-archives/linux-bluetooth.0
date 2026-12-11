Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998850;
	b=Bcyi0tGI2UI6q4vFkFhqXn02yY82j1hkAUZnxEKTaiJdFQgW/mQtB8AW/378bPw3C0pZ
	 VUDjClZioygG+qARyVG8VJ9qm/F6/sutcOXnFr2TZua055716H3FQ8Y98NpJO7Tb5L8np
	 wZ4UHEyS/0TNqA48a/P9EJ2FKGex4HUzIQyXG0+yS1WOZkV4L1El9gdM8nNqCrEzXHS+/
	 JNr3py5SGWk8pZKEGvbaWrJdSyZfDEk/qYN4mloZwMUVjeCukigXiK9gbShikJgIp8aZq
	 cE0wYJN8swlPyRZcmgp8Ob34nkHx4B3nwrY4dwMS5mWSFiqJb6AI8nc9QR6h5xJvK6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998850;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:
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
	bh=TF9fFWvXOASZR2G5RtJOF5ddDqeofXe5JjFJ6DzYP64=;
	b=vb0c5kapyjox4Mg5bUIQ+9K32K3eM4q/+a76pM6DiU5q9ANOxbWFVJiM4dYewAOpUfLc
	 Wk/zFDOcBg0672prW8DX+pEBW6T8E9DEHpJD13bh+p2iP3s7JnjvsAv4vfKRtvi+qQwxV
	 2Qmb/6wMmz+/MSMt81SPLTiseuL3Ai1aYBhKkRF0t4QM+PvsIaE2YntxeKJQYG1PReW2g
	 JulmIE6XkqRKmuNjWLEgvv0Iv2EEhrJ/lpMgX6/IcNREmg+CI8VI+isQg0yyrDU/ZGClg
	 q+gUcKgAqBfN6Qouhe1aKlKkTFs3otkiytlhAuZ1IRhy5Ov7t4z7Q6X0xCT/7i8KItw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b="OOZHHB1/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.26
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011026.outbound.protection.outlook.com [52.103.32.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9F9606A330
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 14:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9F9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=OOZHHB1/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BpnL5Eo4yIlVtg3zOAPqcru17GPSq7KPjez9PrjjMqy8F6GfPd6/bj9mdlHQGQAGUFE2sbbY5Ho2whZbrKb6ib8jRzEJIqFvuwGYpd6/I0FsAMMfBMEO4dRcBmU5mDzOl6te6bwIloPfxdpShmMAd0eMOdlt9vkyfVvFU9Ip2ZPRz1X4k9oKvbc9dtlS0PeyYeQ3V4tCqZENdUcqXvaYKAHZc2NJ//UmYI7druc2NhOUE9adRSPSN85j5qZPGCr9CRqULsppoAxXX6B/MzoxxMT+Tx46N1vBhT3BsAY5+i8/+sTcSV50gneHSwvwalxfRo/SjkHTrpAjzIbHdR+Cxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TF9fFWvXOASZR2G5RtJOF5ddDqeofXe5JjFJ6DzYP64=;
 b=EI0EgDWOuzCmQaUceRmPnzwWZdfAKJt1RtUPyuIJo7tdOi9JW2QVtC/RQ+7J60uye4Pa3dEXJWmLuAOqE/RQHMYkX+/G1Pdqg8FEvz+ZqfsJZ4BM3AaACZFOk4i2GCb3DkxghalVpMt31FBJlWd6Mc/MHjt45TqzOHcHTfKCXv3QiwUQcsmqD+njlqVl06eoD14BjE0FbmusA7lKvC+Gogg5Ovr+MABdPs7v3HZMRunkBPEHhnL8OOfq+zZpNQxU1Sy9mNBmLtADNhiU90wmWJ6pVh2gOyLmRUeOia66K508FG6YXykW3q/obbdC/v3hc/JPcnhnLo7PZoptiCyKzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TF9fFWvXOASZR2G5RtJOF5ddDqeofXe5JjFJ6DzYP64=;
 b=OOZHHB1/UAuHPRWv9H7sjsVuAzwv5/Yxh1soM2dXSHHLuTVINp5NM9N+TlcRbFBWsPV7ol6cbQX2hx0HNTgjGxxEdrShyCMWA4ieCdZ+vQz997p/6tSFr3FkqMt3GmCu/dgXs7nP9dHoC7a4m3VHddwG8a1mhNDNXQ9a4yOrznriJ3JjBbhXTgplF+CbzeSeeV2O3J17mcXBliNK3lltusLUaXYTFXAbTC5+XMNU9702U+x1FgfRGd4Zi4G+BYjleijXBhJXIw0Nz7fg5babIJx3P512I3tvbVXswWiEeyIdhcZjNgvtlceEgY45oKtIJ3bchV0ONexQl+Yym5/32w==
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM (2603:10a6:d10:182::12)
 by GVXP193MB3138.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 14:20:46 +0000
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2]) by FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:20:46 +0000
From: William Burton <will.burton.linux@outlook.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: [PATCH 1/3] Bluetooth: RFCOMM: bound PN response MTU by the session
Date: Fri, 11 Dec 2026 14:20:35 +0000
Message-ID:
 <FRWP193MB2760C3D972EF34AEB4BDFA09A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
References: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0386.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::18) To FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:d10:182::12)
X-Microsoft-Original-Message-ID:
 <20261211142037.19-2-will.burton.linux@outlook.com>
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
X-MS-TrafficTypeDiagnostic: FRWP193MB2760:EE_|GVXP193MB3138:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5de682e3-19a5-4df0-9106-d36006d12fba
request-id: 4b00621c-d87c-4ea9-71e4-08df5791f260
X-MS-Office365-Filtering-Correlation-Id: 4b00621c-d87c-4ea9-71e4-08df5791f260
X-MS-Exchange-SLBlob-MailProps:
	WaIXnCbdHrO+2YmbT5jW+WUSUt4IT5vRLxU7vNxFgIbgwh1MzO7GXulbfKnmB9QJ7ZnubN6e2sH76pll/eed4SpFg/0YyYtgtBcoT/XkA4kEG7pa3Pdo1xzlcHw17wUKEYX1qlrOwcOEW/kStmb1rKQ7dF6q8v1XcEPdnohA8TvAkqbjUAeJhD+Kqg7UQjR03LiGQK4mn0J4QtgqwemJNgJsVZ3RI8482siomBrT5CX7+UAqNoPvCPSXeDoQVBU7qEAnGzG5FAqgsA9KFocIFySHnOd4ot/bXL/1U9dnhs0ixqxtRH99p4UrWxt1K/S/MsriY2zVYFiWd6GQsS0uXHAKRXGnB/IhRp01kOZIdNOP73bsIK8Dw5fvmTggEZVxbnQa/lr5atgAuxPIZWJqP7cHxaK5f8fipotX63osGNJvG9uHSTvUOsPI21m1K9Bxu8cqCr3t9nLkfWyqYRwRhtgAbZmH/qa0l1NW1vODu1CybKLkREJj904A2CG9erkPuSs6E1fQiopEFtsmhFly3bfN92Gji90qjk8iEAMkRsanRn8pnFWGppIt1CmnDEq4LCg7FEgB3aAa+hG2pWunbbz6y+h2Sn3Ob3PZ1/bn4K0/pl+/QNeeNs2TiWu6Xg49dRbK9Hc5OtGDIjx6QzoGovAg9pwbqU26hrYiBSsCvGOJBgO/ZMdrnN2uzdxbsEpMgOX9MPj2L2ul168tqMYnpdZReAvEBnNtHOlG6zlS2Kq/GdVdhLnulJhC5r7uSDjRNqToWpdUgAg=
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|5072599009|41001999006|55001999006|24021099003|23021999003|37011999003|15080799012|8060799015|19110799012|16041099003|4140399003|260925184616899003|25010399006|3412199025|440099028|40105399003|53005399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?rSOHf+eGYGrvQZLYQrfSESXbWroHfwTcMVrnIi+2lJjCzf7aNRJylbzPga7v?=
 =?us-ascii?Q?VULtuouhw4eitaaiMN9bY3VGOCv69lEQQ1F/jiws4NyUphoR0IeS1Qi5SRQQ?=
 =?us-ascii?Q?tnmyDxBmpAzsfQfLH5imh63IjEzpWrcRRQgFRpTdB8gVod05pLN6n/Fquu/N?=
 =?us-ascii?Q?okP72ppSDPr8LkWDyakP4KMGgDZFrY/U7+fh3d/NxzsD87sai1ij7Ya8nRjC?=
 =?us-ascii?Q?Z0Lmclyizz8CY7zYfjVB7lQUADT6Yhaeo52Nb037ANP4Pg5qUy90csYLty1u?=
 =?us-ascii?Q?oF06gjxUAloghSTmrUN2EsgpbzXmPe6yG2cjlxygeJBEcQfhlErsKVu5gz5T?=
 =?us-ascii?Q?rwIYhUXKZrsQD0zljXq7e63zKKaFjCWX/rp50kq67+tOYUl9mBbgoNRk809Y?=
 =?us-ascii?Q?H1SEV87dBPIA3mkd7EsfiJOq8SCaFpv0xOKkHCfJL63bkRvUe5FrbcwvPm7X?=
 =?us-ascii?Q?a6AUHY9mbtJV60iE5T9nKwKbq1Ug91uHSlJ2IO+p+muyyxUtrd5h4rGFhFp3?=
 =?us-ascii?Q?jWhsfATIF/yGBA0yZly5Kx+tuereVcZZVw0V3KYvrTXpUQtXYy4JJIzfvV+4?=
 =?us-ascii?Q?LM8SHIuKV7m3uX2t62zRNL5FXrlNrfiwHIWC1UINezyOnRGqFxCoOrE9G6dH?=
 =?us-ascii?Q?kTrThUbBoYE2dgwvhcL0tdo3FsHsm3ec07hZ8AaiJPmss62Lvqg6KKw04jI1?=
 =?us-ascii?Q?brr7gpnKlBPBsZ+pIEIAlWHiuLC4cZCqLXAGjdL6yPWaWhwzrlpc8BSn7ZI0?=
 =?us-ascii?Q?ITISEfGNwSghZfi0IaSCL1c+s6yY92hTIIdBllwyzAtOtUNnl9WSgJ0DULOo?=
 =?us-ascii?Q?byeQodEm/0O9n5+C4Orb7uXF3nDgs9HUlJMow/8a7DTbtJby5NgJuGSdHUMT?=
 =?us-ascii?Q?AvR9ix6Xs2kwGkCA48ccGYh4B8UuRnmqZ3nuPRCPOzHBmuWelZbpnL2hzMR/?=
 =?us-ascii?Q?ZhfNkIe3JxuihUT2YjsmkLvD7z2L/qaTj2y52U8LTgOo3XkoDf95ZV15HwAP?=
 =?us-ascii?Q?9Ef4kYUiyqFHWfjWqjp3uOBIn1aWy9YsHVlz0dwMsOlr9WTvmsuUNEL6TE0L?=
 =?us-ascii?Q?7B7eNzSE?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PTXACFwxkBvVTQTX1urmjs3XiNrmr2lfG/fwNc0QhVdytLp5LpgZJWg7Dwv3?=
 =?us-ascii?Q?AH4O9rB1iKh21o83e80QBpetrDr3FvKWY/J3pG0WaYu6BYR88P7dGpE11c1V?=
 =?us-ascii?Q?xYOU5RP1LdKQBVrb/iv6aWVaTTt8uXuqbhm9AZnhxlg6AJRrz5kCFL03633y?=
 =?us-ascii?Q?f+eJZwoylNQQjARmyLzGCZJTsw/nDWHopSkDis00/kuC2YJwCHVTOh1DANOa?=
 =?us-ascii?Q?vcMi9AXWpBO3134CVROAmq4YgYp+GpyVkDrYAewD9ExpvqEikRSh5em0ymrf?=
 =?us-ascii?Q?gRslJ3HEhVyreKxwADTM+telDeYQ1aGLuKN/0UoOkQOPqrW6yu1ukGN/TF/F?=
 =?us-ascii?Q?GmbP4+tQVDlxvSxG8lCOrmuHxvaKYwl2kIW2xoACH/RTY6UXmhimVCmmd6wN?=
 =?us-ascii?Q?TXL/nLPu/CWyLSTU1Fi0ZwCKs2ex8SJ3Fieqi6hmHfWFXq4jZgGtqaybjkXV?=
 =?us-ascii?Q?p+74zL3PNwKldfOq4+Adks8a3mKmpTDUAdJ1XlWwW8Mu26bC6yLvM8RVP5A/?=
 =?us-ascii?Q?ssvYvtr4rZcyAB56LSrjTI9MiNjsx2LaBXK3x3dvTcbO/NGupqOWcfgyKObq?=
 =?us-ascii?Q?QqsAfQ8GcZS9vxpB6kIT8OH5cY34ptCrAg6xtiKaFNP9IhRaqUEFiP7qKUgY?=
 =?us-ascii?Q?uwUvwJAxmQBXq2+n4u30Idrm1AsFerQs0kXzb2tH6qq9kbBTUuR+Ot3TaOSi?=
 =?us-ascii?Q?XcALqc1A2xAK9niR5TmXI4veUWiO/uTOmthG8jmx3z3mMoK7A/IOYNUaTTEp?=
 =?us-ascii?Q?1TRsoib+1x33xq+E6MEyTBrcWJjQJGbrNpcGLKzcGbxojvMozBRCBBu9XvRd?=
 =?us-ascii?Q?XzUvHWpv1DRhhs67AmFtyjJWzlWpZlxxVtdwaKz7hk5vaUNijE7OJoq8FGE/?=
 =?us-ascii?Q?9KEz7B6rQ7yU7RT5y9ha92pDK+VAixGslA7HCqUFNSFLDXoeyOYYv2LYTjGJ?=
 =?us-ascii?Q?nJQss6jMA/EwWbnGIBCUVWNwfLnUwzfsYAfpMoU/tQG1wFYwq0HuNbbOt1jq?=
 =?us-ascii?Q?mJqPOoS0CBoSzcSCeoDoSndXldNIvMpdXxl/uzmYwHrfrqYA6/UJZartzVrn?=
 =?us-ascii?Q?BgCoet7A4lmXg61+oWKRM46FzW+G9vlfEWnbiTbjILydHwwEsXGOrPcDbVvr?=
 =?us-ascii?Q?IxBuSv/PygWmnA4NZAH4s/6iU1SGcswbupmStO+N2gf7PwQWiLvmwNtG7NVY?=
 =?us-ascii?Q?GIAm++x8tR8nFHGhxcE4dbbnJ3+5x0BBYzACmzMFVRWSUDjA7FyOc8RuoNAA?=
 =?us-ascii?Q?iLda9XAwwZ7uMvlL5p/waHIPVhO6qnZQQXsKtunX56he6uJwWTqrcjIhF/rU?=
 =?us-ascii?Q?TW48ZRE6WueMqSftTlItrVEKLXgHKB6vMoFS8DkZ7ILgrNPHYgvFFF37jOVV?=
 =?us-ascii?Q?LTRsHbrbRdP/V0oh0pwFrdSD7UTkL1UbmlCDpMEi41dNAqJxgA=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b00621c-d87c-4ea9-71e4-08df5791f260
X-MS-Exchange-CrossTenant-AuthSource: FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:20:46.0200
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXP193MB3138

A peer can advertise an N1 larger than the L2CAP-backed RFCOMM session
in a PN response. The existing bound only applies to requests, so a
65535-byte response can leave a DLC with an unusable MTU: an 800-byte
socket write completes locally but no data reaches the peer.

Apply the session bound to both PN directions. The request flag is no
longer needed by rfcomm_apply_pn(). A KASAN virtual-peer control with an
oversized response passes after this change; it failed before the fix in
the preserved negative control.

Signed-off-by: William Burton <will.burton.linux@outlook.com>
---
 net/bluetooth/rfcomm/core.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index 66c88390c..0f274d908 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -1512,7 +1512,7 @@ static int rfcomm_recv_sabm(struct rfcomm_session *s, u8 dlci)
 	return 0;
 }
 
-static int rfcomm_apply_pn(struct rfcomm_dlc *d, int cr, struct rfcomm_pn *pn)
+static int rfcomm_apply_pn(struct rfcomm_dlc *d, struct rfcomm_pn *pn)
 {
 	struct rfcomm_session *s = d->session;
 
@@ -1539,7 +1539,7 @@ static int rfcomm_apply_pn(struct rfcomm_dlc *d, int cr, struct rfcomm_pn *pn)
 	if (!d->mtu)
 		d->mtu = RFCOMM_DEFAULT_MTU;
 
-	if (cr && d->mtu > s->mtu)
+	if (d->mtu > s->mtu)
 		d->mtu = s->mtu;
 
 	return 0;
@@ -1565,13 +1565,13 @@ static int rfcomm_recv_pn(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 	if (d) {
 		if (cr) {
 			/* PN request */
-			rfcomm_apply_pn(d, cr, pn);
+			rfcomm_apply_pn(d, pn);
 			rfcomm_send_pn(s, 0, d);
 		} else {
 			/* PN response */
 			switch (d->state) {
 			case BT_CONFIG:
-				rfcomm_apply_pn(d, cr, pn);
+				rfcomm_apply_pn(d, pn);
 
 				d->state = BT_CONNECT;
 				rfcomm_send_sabm(s, d->dlci);
@@ -1591,7 +1591,7 @@ static int rfcomm_recv_pn(struct rfcomm_session *s, int cr, struct sk_buff *skb)
 			d->addr = __addr(s->initiator, dlci);
 			rfcomm_dlc_link(s, d);
 
-			rfcomm_apply_pn(d, cr, pn);
+			rfcomm_apply_pn(d, pn);
 
 			d->state = BT_OPEN;
 			rfcomm_send_pn(s, 0, d);
-- 
2.53.0

