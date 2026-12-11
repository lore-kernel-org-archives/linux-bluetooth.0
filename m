Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998849;
	b=x371mW8OPR0i7Pmp9ViNebcRaMyjCwzTf5Jph0wBRp/2MDYJFOZ0eOxJkIT6HiCRaJRB
	 nzbiMOr68bDfTgIE+9pT6qQkawAy1R5FOC7kp4VpZHnlBv0deWUoq0hxCUA1wbgd8ShJZ
	 3DFdnslb2DnrFIOs5W11vTg8XaaKtuYhKNDt2S870BxNIij+iLAmiUDGdwCTHuuayDM8T
	 svUnnFgwDT++mKD1tYi7io3y3HhJ4PU5RXlEThVHguhT22d9h3X3dnHIrvXnYuTxlwzJ1
	 vY7SMjhaPO5xwEXDUpJgkxjZq3GDmA+dHjx+FzMg57P/88VbErifTaVgl6bKrJXg9Vg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998849;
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
	bh=qEXXQANMwhNczvcHXiUI4Bu08p2mdTjIo25DfznHVV8=;
	b=NOpPLzg9SuHWGPjvp59ZTOXV/YShoe1Tzv3bi58SLzxgTprjvPcivbGjBSdi56xyrhl7
	 Bvebm+P1W1zE/bOBqcXz4p5KETlGstWJrvaxpGsLZ3JFuUlnEEh8ixSH0biBbXnrgjz45
	 GPj6D9MJFckhy4e2YDxwYK+QT3BVxq/qwaHHBGT32Jt3Pb5nSOj7mV1PQB4kyxuFpY9UV
	 y8pFYuDMJjsVQaBcXGRUqpZgN9Jz6ca8wLXsh4IZwP8xfvHZ/jNyFOp0bS2S3epxSpZTG
	 W6LsLJ5zGHYKMO2/bA7kNqJ78Yr0wXiVCq0eU3CpYCGk71XknkZ7YKeNBr+7D3d2K7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=q40WD+nq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.35
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011035.outbound.protection.outlook.com [52.103.39.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE82E606A327
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 14:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE82E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=q40WD+nq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eSv6tMMu0I/v617PUuqYYd+PzDR5c/Y4IHEiKrbtj2qSVf9cwq4CCacSdmZMEvwMTfUoJYm6HQ8eOKMAsvPPIujDXqzBuTI1n4pu71CXOMLdeHdKf7HPr1pYWHbHXYPrUHWMmV8wBQ2LbasyuLyMvgNBm6Xyb01w3ZNle+8i10RLNQeT1ZzAj3iZBAIWoTfj+gbf027onDE8EW6E4FMJtfjRodru/RhIxyYJHONp0WnkS2bp00UIzbc5mzMj81BIKoqNDU2Xa40GL63BMmDnE5BIriQXX4oVcPApD4WaOZmn7OFaTQrQzcLBfCAhBRRm5fluzm5Arnk9polvMDiqYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qEXXQANMwhNczvcHXiUI4Bu08p2mdTjIo25DfznHVV8=;
 b=PbCGZ0GdEoRN/wmhHUVA6DVLXsx9knJQroKf4RlYAx5CBEV/BIIumDoPKg3KZ1PpW5mE1eunTmUBZjVtO+NfPTmWhnsEKUdiBTKP1UQEAvlGvyi7+oGe6+l0x+VhRxBtdEzcE1zWUQT8+3QodxODs6blLXmHFuWA04VcUmeG3GEZwJet9k1U1kwz/tan1WcQEhzl50hMY0JDVPc0fN+HAIIJOqO/tO4xx6Vbssjr9yXn+rV40OLxSbSO/HdpEARghwkL6fuueud10dgDxVgZUZOnoWNC2XOpTcSgjrN2K3Klwmzrw5oJLXKrUylqo99/nab0m95KgNwtJSCM1JACxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qEXXQANMwhNczvcHXiUI4Bu08p2mdTjIo25DfznHVV8=;
 b=q40WD+nq1KNmx7jrgvQ4y2cZwrjw6NHJYeeztx1pYTDFF7iHnbIHRC5QCmX8WHc7hHktuJyovd2OCpLmbDTh9OibA8H/lHJFkuS+7M3M7qxTvDXWfNTm8545r+Ge5p+y876ao3zMRgW37yObWgFMtU/TkMYtouvid+lwyvNSYuse5PWf9Lk532zXEFUN3AG4lBdBfwP4IbxKckQVn34dRPLN7DURaT3ytMpZbiBR6RfRloIsUm4wOqDEvnLDKeHz6OmUegZB31koHg6XsdYpnawSLzqzu2aNmJQ9+fQxiuXcxvx8x8KHS/Ww48h2HOfU9vKVydje1zNXzRcbk5iPuQ==
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM (2603:10a6:d10:182::12)
 by AM8P193MB0914.EURP193.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 11 Dec 2026
 14:20:47 +0000
Received: from FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2]) by FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 ([fe80::5b3:7dc9:dfe0:e7e2%4]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 14:20:47 +0000
From: William Burton <will.burton.linux@outlook.com>
To: linux-bluetooth@vger.kernel.org
Cc: marcel@holtmann.org,
	luiz.dentz@gmail.com
Subject: [PATCH 3/3] Bluetooth: RFCOMM: validate frame length and credit mode
Date: Fri, 11 Dec 2026 14:20:37 +0000
Message-ID:
 <FRWP193MB27600E4A21A5572AC38E696AA2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
References: <FRWP193MB2760AFCC2DF6FD8AF6A94C64A2532@FRWP193MB2760.EURP193.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PA7P264CA0386.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:399::18) To FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:d10:182::12)
X-Microsoft-Original-Message-ID:
 <20261211142037.19-4-will.burton.linux@outlook.com>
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
X-MS-TrafficTypeDiagnostic: FRWP193MB2760:EE_|AM8P193MB0914:EE_
X-MS-PublicTrafficType: Email
client-request-id: 73fcfb2c-0904-40f9-ab07-694ad20a8aa0
request-id: 918c90c3-48bd-4171-10a2-08df5791f308
X-MS-Office365-Filtering-Correlation-Id: 918c90c3-48bd-4171-10a2-08df5791f308
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|23021999003|12121999013|260925184616899003|5072599009|11091999009|41001999006|37011999003|15080799012|25010399006|24021099003|55001999006|51005399006|8060799015|19110799012|3412199025|440099028|40105399003;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?4UzHndiN96L3AaBpsWNnMkufNLXvmrqjcB33tSWBUsdTvTKACamM9gzRpsK6?=
 =?us-ascii?Q?aGQooKHDUVL/aUp7uZJTrdugeJ7JmMPQ6ZpqqDDG46Lb6EjuRQumEuBwbiKA?=
 =?us-ascii?Q?wGiTKK4OfG8yZnSHhVS4Vo1gNq4W4ODnFcpOYJfcL/Cf9CjpawcNYNAnNEAu?=
 =?us-ascii?Q?F1RcQIcspBTyNQN19tm0Ne5ydUyCjCe+bF1bDJo2QzsmueS8HfSfGTNxSblQ?=
 =?us-ascii?Q?xxmoVT1Pptehfdd8dZ7llb1ZjRb1ciPQv9O2JPIyAJslI6Ifcfa6D4mTvQwg?=
 =?us-ascii?Q?dAnA+54d6RAAmG6q04pla8/cXFijNY/gBfCuxCYdv/rn0smqf4+rDAq4cg1A?=
 =?us-ascii?Q?MkHPdUcFWAf1bW29N7Y9cMKh+eyCELZgK09sA8MY1yp4N6cmpzIt1eG2anTD?=
 =?us-ascii?Q?Ej3hAH/9m29kneDldkRQM7wLqhjP9rZUwKF0FAZjWK4ZA+yddMZB6ar0Dzf2?=
 =?us-ascii?Q?IHLD2h58BE1JOSoTuQ3FsPS331NtNm+ujxq/p6aS1Zu54HAp8wuz+FMOyc3w?=
 =?us-ascii?Q?HoFQh4RHxN40tdPIdfNZxnl+jYkTPx9rcvRLrCBNNh/fdB3YFHmTqNEtgwQL?=
 =?us-ascii?Q?xyuolFhLtwaw6HXp1XT4bm69LMWtrSBAdkIq5B8qX4bPEiXnojWBSpsMYiL/?=
 =?us-ascii?Q?DUOTz4FOuaXP8nXXGkAqamt1Unx8BBwratb3EdX/dCrKU3G7E59G5EKFJg9p?=
 =?us-ascii?Q?VVUbvCCMv+43TtyMlBU97deWKWpCZR28BJfruww+RhxSdwSGJjjS6+WbuPnz?=
 =?us-ascii?Q?hAts0fpsJYQZbfdITq1eaaI7Zd3bYwKuu1Nj3hqYBWfRDd+86jJrzGfxed+C?=
 =?us-ascii?Q?aGbqixK25g3In0TWofm4nhOzr/WyrB38bX3WsVlzXIIiwsnD90Ul8YtZHXqg?=
 =?us-ascii?Q?YS2N8lbe+9h18T21IplWvQI7xbNxvJkWCdW8YvFkI8SYdZB93S6CGl+yKZA/?=
 =?us-ascii?Q?uDVjuHICHJ/f0vnF6bjGTPx/wS3+kpT9ib/rtcKrX0MumGkryWTHR9eqZkOc?=
 =?us-ascii?Q?Qzyg8l19KK1pmok44qCA7LC64rs7zc9dAr3Lv0wICiUsX1jFtHTkM1jP5ACP?=
 =?us-ascii?Q?CsYrCPLtr9A4nMb1frGm8eVjNnK8sUjQqCMCc9WTMLWWHE36CiU=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?OoSH4rLx43DVcXPt2uR4ut4jal+zu8c4JUZ7LJCJyYyS4yQVRuYfQ2gsvYnR?=
 =?us-ascii?Q?uk+jJ2Of6hTttBOcJROBSuTW09tSlIdM4EGoZ+pS6bTfDVDQfvAJ2gt6zBQb?=
 =?us-ascii?Q?aub1AeKv9CPApphZwIuy5nMrrYcp0hZ905ETpawGXX9NL2se9myHOTHNFfLi?=
 =?us-ascii?Q?QX4miltUNEwTI11kx290+sJ80/whs9mYnaSD7if9W8g05dLcEbAtWN88Fh0G?=
 =?us-ascii?Q?qYvgKmgxyaAfrSg3XP1VVfBT3rqYTx3LN8QBwSOoHrhpRfF8Ev/+NZx4H3eh?=
 =?us-ascii?Q?TEGfQqa25c5lkhcoxIDw3veae8U//NQZqNG6YBJFD0SPn+fCYuRCRNNuJcZD?=
 =?us-ascii?Q?s8Bwt3ge0p1RNdBSwM/MgZcgzPsQjtXDdtYtve3lHlT6cJMtwM8WYX/16V/x?=
 =?us-ascii?Q?t+qdyWATywXD6lJ1ox7cohXALBS4anyJUDpHr9JyC0GViYHWlIJPjqLI/0wg?=
 =?us-ascii?Q?gmwJHGDlM1TGdcEp6muGVh3IjzLeqUtQLCBMjJX4jJVPHhSXFbB9uOFS3mni?=
 =?us-ascii?Q?OZNbLu7ErVbwpXJ89SiKhbXM/AUdZb+T6CU8QR+1n2ojYuvG3PylUIays7r2?=
 =?us-ascii?Q?yQn9G6fI6mCseblRzc6S/BsJHiqlZgKKOCPnQ/Wze1MDBSZ+ebO6kTDH8KlS?=
 =?us-ascii?Q?bY3BQHeYK+PGTVKZuhO5qOAl9wLjNbXnLfXj/goqWRzLHS/JMVvl7SRNHhTq?=
 =?us-ascii?Q?3rnWuxVtLuRNMLCtRKFHcXDQ9ahP5nY/sdXs0H6760Esdwf8ZGaauqOW1y0B?=
 =?us-ascii?Q?u1PkypPwrvQB6No8JRYMHRzgDbZp32ZRTlfPmQv4/JAPdycHFXwxzVte1hLb?=
 =?us-ascii?Q?wWm17TPTgTxyyyv+tmmtdkJACv7aA+1xU2c7ZE22gdIzNAD02nE4GCcq/Jev?=
 =?us-ascii?Q?8Qs6ML12XHqmhvvs8gAID8dZSPz3lDPZFR5I4L9SpE8kAc0GH2zLffSEwSMs?=
 =?us-ascii?Q?aONDrWeo1SJjOpor+LccuH3zLIkCAXqSDWG5DjOom5PTn7skH825i+q7xKav?=
 =?us-ascii?Q?MTbJjcOrH/MRh6j+nfMllg2pCvjUQ3YDA/85+0dRikMrpcrGTyAf2G8lXXfQ?=
 =?us-ascii?Q?sBBM7HJKCZhGliZZ1e1JQZxJPr3Z0gKPiUAsfFhnN1xOmJEXujhKoqugjZel?=
 =?us-ascii?Q?1SdpULG4O6PhfcC2rTWT0CjP5tOTii5oW11o3VUbLQKbt/f0de2GS9LOS6j2?=
 =?us-ascii?Q?SC7Nl2ndUEAXqSY1IxUx2gPThqKqoRNNxwJzrXz6WRp/ZSZkFUpNXkFcShb1?=
 =?us-ascii?Q?nHC5QAase9toZ6CLn0xdMmcQyeXOQyY1fACbRmWaDqDW0WxqEPjRB0yf6h1p?=
 =?us-ascii?Q?0bFFFEhxubLjqwqoCeKaxxuGQNJyTWZQAGKmENRJIbAkEeKcYA5eelAf4VVS?=
 =?us-ascii?Q?tAi1fPKSRWO9ovOQiUNydMAUYabZBGo7inaTcroyPIdqvCtwNQ=3D=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 918c90c3-48bd-4171-10a2-08df5791f308
X-MS-Exchange-CrossTenant-AuthSource: FRWP193MB2760.EURP193.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 14:20:47.1251
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P193MB0914

The receive path checks only that a header and FCS exist. It can
dispatch frames shorter or longer than their encoded information length.
A UIH/PF data frame may carry one extra credit octet, but only when the
DLC negotiated credit-based flow control; without that check the extra
octet can reach a non-CFC socket as data.

Decode the one- or two-octet length and require the expected payload
size. Allow the extra UIH/PF octet only for an existing CFC DLC. KASAN
BlueZ RFCOMM passes 39/39, including short and long frame cases;
distinct non-CFC and CFC peer binaries each pass the extra-octet
control.

Signed-off-by: William Burton <will.burton.linux@outlook.com>
---
 net/bluetooth/rfcomm/core.c | 52 +++++++++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/net/bluetooth/rfcomm/core.c b/net/bluetooth/rfcomm/core.c
index e160978a0..20d7b1a60 100644
--- a/net/bluetooth/rfcomm/core.c
+++ b/net/bluetooth/rfcomm/core.c
@@ -1886,6 +1886,35 @@ static int rfcomm_recv_data(struct rfcomm_session *s, u8 dlci, int pf, struct sk
 	return 0;
 }
 
+static bool rfcomm_frame_len_valid(const u8 *frame, size_t len)
+{
+	size_t header_len;
+	size_t actual_len;
+	u16 payload_len;
+
+	if (len < sizeof(struct rfcomm_hdr) + 1)
+		return false;
+
+	header_len = __test_ea(frame[2]) ? 3 : 4;
+	if (len < header_len + 1)
+		return false;
+
+	payload_len = frame[2] >> 1;
+	if (header_len == 4)
+		payload_len |= (u16)frame[3] << 7;
+
+	actual_len = len - header_len - 1;
+	if (payload_len == actual_len)
+		return true;
+
+	/* UIH/PF on a data DLC may carry one credit octet outside the
+	 * declared information length. DLC credit mode is checked later.
+	 */
+	return __get_type(frame[1]) == RFCOMM_UIH &&
+	       __test_pf(frame[1]) && __get_dlci(frame[0]) &&
+	       payload_len + 1 == actual_len;
+}
+
 static struct rfcomm_session *rfcomm_recv_frame(struct rfcomm_session *s,
 						struct sk_buff *skb)
 {
@@ -1898,8 +1927,7 @@ static struct rfcomm_session *rfcomm_recv_frame(struct rfcomm_session *s,
 		return s;
 	}
 
-	if (skb->len < sizeof(*hdr) + 1 ||
-	    (!__test_ea(hdr->len) && skb->len < sizeof(*hdr) + 2)) {
+	if (!rfcomm_frame_len_valid(skb->data, skb->len)) {
 		kfree_skb(skb);
 		return s;
 	}
@@ -1907,6 +1935,26 @@ static struct rfcomm_session *rfcomm_recv_frame(struct rfcomm_session *s,
 	dlci = __get_dlci(hdr->addr);
 	type = __get_type(hdr->ctrl);
 
+	if (type == RFCOMM_UIH && dlci && __test_pf(hdr->ctrl)) {
+		size_t header_len = __test_ea(hdr->len) ? 3 : 4;
+		u16 payload_len = hdr->len >> 1;
+		struct rfcomm_dlc *d;
+
+		if (header_len == 4)
+			payload_len |= (u16)skb->data[3] << 7;
+
+		/* The octet beyond the declared length is a credit only when
+		 * credit-based flow control was negotiated for this DLC.
+		 */
+		if (skb->len == header_len + payload_len + 2) {
+			d = rfcomm_dlc_get(s, dlci);
+			if (!d || !d->cfc) {
+				kfree_skb(skb);
+				return s;
+			}
+		}
+	}
+
 	/* Trim FCS */
 	skb->len--; skb->tail--;
 	fcs = *(u8 *)skb_tail_pointer(skb);
-- 
2.53.0

