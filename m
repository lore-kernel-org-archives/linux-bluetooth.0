Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998850;
	b=MtXzJRZOc26HsdanaHiE7EhVet9Rx7fSV8IggxMzPqSQ6u1KCZFtH6KbIUMEoY/gM/v9
	 vr8zikjUlZudUTPz5KbDJHk8CVa+7S9tVDj01c9tx6t3NL5al8/PKqtb82Fju0Fq9A7mG
	 I4z6kjqf0gZsawLYTHhtuGzgODwQEbwpaDXL5VMvwdpJL91WdZbxgGv3f7K5XQ8N+YzeK
	 xL1ZgOPEiErqJcVX3A++thERn8Z+m7z6KjBcJ1/ikcIpGK7V1IPec5ijvlP/h9jMalyJq
	 B6HTRVgbAdcyJNKjLjhASkJNsk5/YxCyF6jQFP8u09JNFXlg/htarWLU6OugsMtvgRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998850;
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
	bh=zFjeARINqnvpiCIfV5Qkx0PdSOxW6KotinJypmvIftw=;
	b=ob6KGp6PEX/bPS2WVo+vQIszuVkXoRCgAk06jzKIYBofL0qiBnctgFiEkK4HMNRNZNqD
	 i2a3XC+9LMMNezWrYv0c1hjB8jzyM7ZQ92wtuulLZUv84b/XHLTj1Dh77cgomPTOn+27z
	 /t2di8mtojRlAUPAM0Smb9a9iAzg//+uXP9xdfXcvosOkTU5TV91ZWy7nwWLCOgIpeH7E
	 AjQpoGI4EmM30SEB5sTyzWq7u3Xp5uwwPCgVyVFKwKZbFp1z57wixuL6al3Oqxy2bsOy/
	 D95dBn99oiKKCJoOjvNOYfrCB/Y6qO7pWIoWWKv9ZNpljZ6BQcFPFnPV00wc4e41M5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=PBmbfD96;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.25
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazolkn19011025.outbound.protection.outlook.com [52.103.32.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87CE0606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 14:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87CE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=PBmbfD96
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uN4kR1FvvUGcK2zZJh0R4qjTwnwe/OULb9vKaHi5JZrsVhjg5mIjaPNQI5mhiIr83Nn9O8c9Udbd+jRc35UHq1GsxpsVGL6jTNym6kb7h8kozg09mRJ7SGMM7edvyqRfukGGojGqzdRmnJmiB8+kJxyj1xOrCVDU+yDt3EzK4p8BUXCqPKUUGEH9IK8rnEovZyw4ylLHjUBzYWnIuuvFTSK9dU/xI0inalz3ibjH75yJb0J/Dt2bmQzMlHOqttf41Agluz+oNeSLwSfMeduwdx0jUK24yqt5feV8LIGy4x2HAgkVZjS8QPuLCnCDpf5bMhl+zePJq+A3sjSpt44tfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zFjeARINqnvpiCIfV5Qkx0PdSOxW6KotinJypmvIftw=;
 b=o/AUF6nNSUeEFhrJGuJSOpnN8j8fFljzuuDvJJnzDK3XaF++S2XjWJ6rBIUpc/i6wYfbIcmbqoh92WPNNRYDWOXAxqH/7jMW7vURfg/KyrlrhV7XL2MR39raKAslMvOaTnQYMIiLbXJrKYnhcPMTzpSsMYnD3rCmUD94EcgXeRehKlEAS7notA9eYS3tz8xZtWeYmt15rCEicIy8LJpULkpHiYC7f2hVaHbKAxRYlTGXQHitkHot5iZAqseirP5hbbJOdceqhbIAOchtyZAYNxa47NL3KkAhP8ROZOdA0KbVnBu7Gou24t/wkb/TVnz5Urzyw2WROfwBZag3uTVBMw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zFjeARINqnvpiCIfV5Qkx0PdSOxW6KotinJypmvIftw=;
 b=PBmbfD96ZniQ/jUzxot8adcP8EQLjoQ9Eeyr89sGbnxEvmo95e50l/fwNqFYbii5ADVZlxcTqp0fe9bsdBXn+EY3jEcORHl5K3ptA7UH5tB/USMTyS26QXHEXpzFSKSySNEsOuSTPWpoSEKc9bs6hbhrblkk83sSBRbZhBngpxmVOf/B4Wxn23GviR/BNFtTdS8lvSzIF6YYEiDTtZeuKuNFmrqF1qDpCkSbqIPz2uzvAUsSVZN7KkXDnXY77ruGfjFvs/ESfiNUmGAziNUnz9to0iVMACXiauyDHsS1J3R+xmOlFAU0NTyU6pzLX3BJVt15OstDnRYAqmG5VpJ1Fw==
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM (2603:10a6:d10:182::12)
 by PAXP193MB2107.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 14:20:46 +0000
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2]) by FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:20:46 +0000
From: William Burton <will.burton.linux@outlook.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: [PATCH 2/3] Bluetooth: RFCOMM: bound MCC payload by its declared length
Date: Fri, 11 Dec 2026 14:20:36 +0000
Message-ID:
 <FRWP193MB2760394023F03D7050ABC4CFA2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
References: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0386.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::18) To FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:d10:182::12)
X-Microsoft-Original-Message-ID:
 <20261211142037.19-3-will.burton.linux@outlook.com>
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
X-MS-TrafficTypeDiagnostic: FRWP193MB2760:EE_|PAXP193MB2107:EE_
X-MS-PublicTrafficType: Email
client-request-id: dc6754bb-fac4-489c-908f-615972a5f487
request-id: b456e85f-3847-45d6-48b0-08df5791f2a8
X-MS-Office365-Filtering-Correlation-Id: b456e85f-3847-45d6-48b0-08df5791f2a8
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|55001999006|51005399006|25010399006|41001999006|23021999003|37011999003|19110799012|8060799015|5072599009|260925184616899003|15080799012|40105399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?ZCObR6mlt5jqSXlrDlGAnKf6XxVBIx0EbcPVjlMxG5rejFhp22n7OFw+y/8x?=
 =?us-ascii?Q?2b/vO+CE3igXFtgYezwajGb5LsdoVtrB+PVu2pTv7rBPX2FNZ0VhGuBQ4Ast?=
 =?us-ascii?Q?/hFVFISDxAbDa6SZIMM7nP+fWB8/XhHS8WA9vzZOs3vrrA0A87rcLu4N6kml?=
 =?us-ascii?Q?3hZW30nUVlQxcU2f+HIL61ujDx5+An213Qkqj6F1Zx6qpd6omQMun8zD8jMX?=
 =?us-ascii?Q?EeAsEkmfBxtk5zDIfNVpQuSEwzZJzRuK2tRetmxF3L0D+Tb//H6hnSvulpoX?=
 =?us-ascii?Q?NHv2iY+whVKrC+fsEYERJMu+o2pKbuJx49XxKEAwL20nBn/9DpN5QgNHZPbw?=
 =?us-ascii?Q?ooQeCbn61llW0AKwdAag5rBc2f1LxPU+pJO6ur6sKNsSUk45gE3pdpA4IQ6J?=
 =?us-ascii?Q?m2d/IVAk8oa03DF0vhLc0o+AQ6pgnCy9iOU3RTtaOpFLpL5MlmJU3UkWTb/1?=
 =?us-ascii?Q?+x7MCyYVbK6mgMzHEhT9csFVOP/5/njJ7syTuDsLGnkpWmA9N8EXUa6e89ub?=
 =?us-ascii?Q?AFRRXev2N9mSZE6OgyLVKa+h4EbliMBuOCaww2AlLq5jVHN5EehxV9zBM5xr?=
 =?us-ascii?Q?H6IUiqIuYqs3DDEYYcJ2OLtCO+P67FLYZ6HxaFWMYjmiD9CiSW/W74IfFPm2?=
 =?us-ascii?Q?HmmAUhHhoBe97HBOrKLSo4axcVI0VKCdhmVii8Z19U+bb6m9ndf5ksZPysE9?=
 =?us-ascii?Q?MehbR/0Di0CzXc8vNJFUC7Lza4Ryl0LrGhsLm5InXQOecCo20HbTDRdF4VyX?=
 =?us-ascii?Q?f0GY5vx9Pt05vJcj+EMjlEb0IQx1neoe5K/cm70JwGShbWGap7v6S+UlGszw?=
 =?us-ascii?Q?dFpmptUF5UBVaSlOMMRvEJbDgWlpOGgjmfV+TFG/duYCoUj4C1ghR8hz6MYh?=
 =?us-ascii?Q?45zsGYuvHfHZZydlCwNd1Yf2KIFR/do9vvWaQ9As0s/PhA/E748XVHjGe23y?=
 =?us-ascii?Q?LXNiPybhk9E9yPCdM8cGenajuv9f3fzaomYyalk5Ly4t6sDJmdgl58jyaatm?=
 =?us-ascii?Q?RS/IZYUj7fo7Wy3rymytw0A02T0k9ErBvZv397RCYv3Z2NY=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?MTKsEIMTPb7lwoHXmEe4e2me409mWUQ7tbbpX5+I4o+X+pxq+OTX8hybFBtv?=
 =?us-ascii?Q?fE3a3srAz6anTgktKsmPkMPDzLYdZKIIaiVQD3q4cWwTROKTvw0D0Oieg5vv?=
 =?us-ascii?Q?X3u9DWP7JumYD5rl7DfJN/EJSn++uves1KJ0iP2D2utf8xVbJPIf7d/3OftY?=
 =?us-ascii?Q?rZia4xKqWrfZOVUqnk21nG0grO9eFAt4O/4YnxKRzXVEagyo6YWmNVHRfj06?=
 =?us-ascii?Q?prw63zQX9r3C005AguzNTWZdnLgLZJP416Iw6tq1h/J29IZF9B1YoNbBgd8F?=
 =?us-ascii?Q?NluxJUs84mfSwdQDnqRZaZbjNmBFX1p2PRXKUK6lwCGrxqJE8aptGdOiYX6f?=
 =?us-ascii?Q?tH62DbjCPc8/Oy3TgzAKYK1Exy5cFaF1xRLq9DqJyfm+vLXvHLaZ2V+DaFai?=
 =?us-ascii?Q?iL/rE/I4LXOBez5m4Tj3WYIaW1dGejUNAo+Q4KcoYVt1IPwG8rm90s4h46qg?=
 =?us-ascii?Q?HqthwHJ27VKyxxVof1FFRcwVd/p3yl9gZtfzoi50o7IzvE3uz8w7YRl5NXek?=
 =?us-ascii?Q?m2qeJxGSDn4NwumXh2Wnrwbck5mBAenvaW9tx2efMU6bzwxSJoYBsv/s7NRU?=
 =?us-ascii?Q?k8qqXKc/2GIlo54oSJjYrxz75lpStRaM2j6xbJl2y8u0NoItvlz2ab+e0skF?=
 =?us-ascii?Q?aXC/xcA4SWmh6UtPkA91JoFahn2GYeC5t+QH0gTcJ2q868KD0urbaGMS0T2S?=
 =?us-ascii?Q?Yn4yrn/LGQTgb1UhWtb4j8gsi9EFv8OiCEo/jcF3y6Hk2CJGzilPZ9QiDiqa?=
 =?us-ascii?Q?imwl26wrvUSdZsEF5mJHRVhVWrRw9OO1wQOxrf49hXV7+R3xWwoVzxCGjJqe?=
 =?us-ascii?Q?7SKd+lQr5RDvyOws5w6LSHrHaJe+bLxTucupGVLIS3MLlvh8Cgn/Cuy2swBK?=
 =?us-ascii?Q?0puo39S4qg9Yx3iWbjlJhbHnP38wmC41w3MOtGhh0lz7AWz8b9edpuh38cfu?=
 =?us-ascii?Q?8eKkDN2lYCjedv01/O7HyD7YYQnW1RbYvv+U0Xm4jL+wQvTKJR23Q9E/ahzh?=
 =?us-ascii?Q?IazmzcTgaakqJ1hOix9Tpln3tf8muRxyoHLNoMPUp/aknfEWicabgfONJvXo?=
 =?us-ascii?Q?aH4eBxtZnonT8UGnyaKEbc5Mfsfludogl9g8WOLGMHN91xd9oYr4quwD/Sz5?=
 =?us-ascii?Q?FJJKVbEUfcxi0d98LoqHV1UCZ4I3+y75QIZaWM7BZTFZBvfPiFCBPvjpe8oX?=
 =?us-ascii?Q?o2N4wiWmjKACvj3cwsgfbNtqLkBEHb1FINCSpC+j/TeEGymjasJUuXtLQa3R?=
 =?us-ascii?Q?+FwYRgZ/ExQQk5t8wz1hogsfZevAwRT9vKc9RkWSVoitQq+g+MzBVWLLUcXz?=
 =?us-ascii?Q?vpBPVHpO72OL8XyzHOBwK15aX2x07nKLZuZn2TuZODdtWetDZTIK62ftXrKD?=
 =?us-ascii?Q?cchCIVbWO47cZ+H9mX8jnCBYmPFMpGlmf0/U5QKL+ZM+0+Ypzg=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b456e85f-3847-45d6-48b0-08df5791f2a8
X-MS-Exchange-CrossTenant-AuthSource: FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:20:46.6495
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXP193MB2107

The outer RFCOMM frame may contain bytes beyond the length declared by
an inner MCC command. The old dispatcher passed the entire remainder to
the command handler, allowing malformed short commands to consume
trailing bytes as their payload.

Reject a command whose declared payload is missing and trim a longer skb
to the declared length before dispatch. Four malformed-MCC peer controls
pass after this change and reproduced failures on the preserved unfixed
tree.

Signed-off-by: William Burton <will.burton.linux@outlook.com>
---
 net/bluetooth/rfcomm/core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index 0f274d908..e160978a0 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -1797,6 +1797,9 @@ static int rfcomm_recv_mcc(struct rfcomm_session *s, struct sk_buff *skb)
 	cr   = __test_cr(mcc->type);
 	type = __get_mcc_type(mcc->type);
 	len  = __get_mcc_len(mcc->len);
+	if (skb->len < len)
+		return -EILSEQ;
+	skb_trim(skb, len);
 
 	BT_DBG("%p type 0x%x cr %d", s, type, cr);
 
-- 
2.53.0

